namespace eval ::gpdk090 {
    variable sheet_resistance [dict create]
    foreach model_file [glob -nocomplain -directory [file join [file dirname [info script]] ngspice] gpdk090_res*.lib] {
        set model_stream [open $model_file r]
        set model_text [read $model_stream]
        close $model_stream
        if {[regexp -nocase {\mRSH\s*=\s*([^\s)]+)} $model_text -> rsh]} {
            dict set sheet_resistance [file rootname [file tail $model_file]] $rsh
        }
    }
    unset -nocomplain model_file model_stream model_text rsh
}

proc ::gpdk090::instance_property {instance property} {
    set value [xschem getprop instance_notcl $instance $property]
    if {$value eq ""} {
        set template [xschem getprop instance $instance cell::template]
        set value [xschem get_tok $template $property]
    }

    return $value
}

proc ::gpdk090::numeric_property {instance property} {
    set value [instance_property $instance $property]

    # Schematic variables are shown as entered on the device labels.
    if {![regexp -nocase {^\s*(?:\d+(?:\.\d*)?|\.\d+)(?:e[+-]?\d+)?(?:[afpnumkgt]|meg)?\s*$} $value]} {
        return ""
    }
    return [from_eng [regsub -nocase {meg\s*$} $value e6]]
}

proc ::gpdk090::resistance_label {instance model length_property width_property {segments 1} {connection series}} {
    variable sheet_resistance

    set instance [string trim $instance]
    set length [numeric_property $instance $length_property]
    set width [numeric_property $instance $width_property]
    if {$length eq "" || $width eq "" || $length <= 0 || $width <= 0 ||
        ![dict exists $sheet_resistance $model]} {
        return ""
    }

    # Match the nominal sheet-resistor model used by the local ngspice deck.
    set ohms [expr {[dict get $sheet_resistance $model] * $length / $width}]
    if {$connection eq "parallel"} {
        set ohms [expr {$ohms / $segments}]
    } else {
        set ohms [expr {$ohms * $segments}]
    }
    return "R=[to_eng [format %.10g $ohms]]\u03a9"
}

proc ::gpdk090::resistor_annotation {instance device {segments 1} {connection ""}} {
    set instance [string trim $instance]
    set rows [list "$instance  $device"]
    if {$connection eq ""} {
        set length_property l
        set width_property w
        set segment_label "Segments=$segments"
    } else {
        set length_property segL
        set width_property segW
        set segment_label "Segments=$segments ($connection)"
    }
    set model gpdk090_[regsub {_2$} $device {}]
    set resistance [resistance_label $instance $model $length_property $width_property $segments $connection]
    if {$resistance ne ""} {
        lappend rows $resistance
    }
    lappend rows $segment_label \
        "SegL=[instance_property $instance $length_property]" \
        "SegW=[instance_property $instance $width_property]"
    return [join $rows \n]
}

proc ::gpdk090::mim_annotation {instance} {
    set instance [string trim $instance]
    set area [numeric_property $instance area]
    set perimeter [numeric_property $instance perim]
    set multiplier [numeric_property $instance m]
    set rows [list "$instance  mimcap"]
    if {$area ne "" && $perimeter ne "" && $multiplier ne ""} {
        # Area and fringe contributions in gpdk090_mimcap.lib, scaled by M.
        set farads [expr {$multiplier * (1e-3 * $area + 1e-10 * $perimeter)}]
        lappend rows "C=[to_eng [format %.10g $farads]]F"
    }
    lappend rows "Area=[instance_property $instance area]" \
        "Perim=[instance_property $instance perim]" \
        "M=[instance_property $instance m]"
    return [join $rows \n]
}
