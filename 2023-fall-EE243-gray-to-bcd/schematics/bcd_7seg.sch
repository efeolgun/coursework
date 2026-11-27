<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="artix7" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="inp_B" />
        <signal name="inp_C" />
        <signal name="inp_D" />
        <signal name="XLXN_5" />
        <signal name="a" />
        <signal name="b" />
        <signal name="c" />
        <signal name="d" />
        <signal name="e" />
        <signal name="f" />
        <signal name="g" />
        <signal name="XLXN_13" />
        <signal name="XLXN_14" />
        <signal name="XLXN_15" />
        <signal name="XLXN_16" />
        <signal name="XLXN_20" />
        <signal name="XLXN_21" />
        <signal name="XLXN_22" />
        <signal name="XLXN_23" />
        <signal name="inp_A" />
        <signal name="XLXN_25" />
        <signal name="XLXN_26" />
        <signal name="XLXN_29" />
        <signal name="XLXN_30" />
        <signal name="XLXN_31" />
        <signal name="XLXN_32" />
        <signal name="XLXN_33" />
        <signal name="XLXN_34" />
        <signal name="XLXN_35" />
        <signal name="XLXN_36" />
        <signal name="XLXN_37" />
        <signal name="XLXN_38" />
        <signal name="XLXN_39" />
        <signal name="XLXN_40" />
        <signal name="XLXN_41" />
        <signal name="XLXN_42" />
        <signal name="XLXN_43" />
        <signal name="XLXN_44" />
        <signal name="XLXN_45" />
        <signal name="XLXN_46" />
        <signal name="XLXN_47" />
        <signal name="XLXN_48" />
        <signal name="XLXN_49" />
        <signal name="XLXN_50" />
        <signal name="XLXN_51" />
        <signal name="XLXN_53" />
        <signal name="XLXN_54" />
        <signal name="XLXN_55" />
        <signal name="XLXN_56" />
        <signal name="XLXN_57" />
        <signal name="XLXN_58" />
        <signal name="XLXN_59" />
        <signal name="XLXN_60" />
        <signal name="XLXN_61" />
        <signal name="XLXN_62" />
        <signal name="XLXN_63" />
        <signal name="XLXN_64" />
        <signal name="XLXN_66" />
        <signal name="XLXN_68" />
        <signal name="XLXN_70" />
        <port polarity="Input" name="inp_B" />
        <port polarity="Input" name="inp_C" />
        <port polarity="Input" name="inp_D" />
        <port polarity="Output" name="a" />
        <port polarity="Output" name="b" />
        <port polarity="Output" name="c" />
        <port polarity="Output" name="d" />
        <port polarity="Output" name="e" />
        <port polarity="Output" name="f" />
        <port polarity="Output" name="g" />
        <port polarity="Input" name="inp_A" />
        <blockdef name="or3">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="48" y1="-64" y2="-64" x1="0" />
            <line x2="72" y1="-128" y2="-128" x1="0" />
            <line x2="48" y1="-192" y2="-192" x1="0" />
            <line x2="192" y1="-128" y2="-128" x1="256" />
            <arc ex="192" ey="-128" sx="112" sy="-80" r="88" cx="116" cy="-168" />
            <arc ex="48" ey="-176" sx="48" sy="-80" r="56" cx="16" cy="-128" />
            <line x2="48" y1="-64" y2="-80" x1="48" />
            <line x2="48" y1="-192" y2="-176" x1="48" />
            <line x2="48" y1="-80" y2="-80" x1="112" />
            <arc ex="112" ey="-176" sx="192" sy="-128" r="88" cx="116" cy="-88" />
            <line x2="48" y1="-176" y2="-176" x1="112" />
        </blockdef>
        <blockdef name="or2b1">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="32" y1="-64" y2="-64" x1="0" />
            <circle r="12" cx="44" cy="-64" />
            <line x2="64" y1="-128" y2="-128" x1="0" />
            <line x2="192" y1="-96" y2="-96" x1="256" />
            <line x2="48" y1="-48" y2="-48" x1="112" />
            <arc ex="112" ey="-144" sx="192" sy="-96" r="88" cx="116" cy="-56" />
            <line x2="48" y1="-144" y2="-144" x1="112" />
            <arc ex="48" ey="-144" sx="48" sy="-48" r="56" cx="16" cy="-96" />
            <arc ex="192" ey="-96" sx="112" sy="-48" r="88" cx="116" cy="-136" />
        </blockdef>
        <blockdef name="or3b1">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="28" y1="-64" y2="-64" x1="0" />
            <circle r="10" cx="38" cy="-62" />
            <line x2="72" y1="-128" y2="-128" x1="0" />
            <line x2="48" y1="-192" y2="-192" x1="0" />
            <line x2="192" y1="-128" y2="-128" x1="256" />
            <line x2="48" y1="-176" y2="-176" x1="112" />
            <arc ex="112" ey="-176" sx="192" sy="-128" r="88" cx="116" cy="-88" />
            <arc ex="192" ey="-128" sx="112" sy="-80" r="88" cx="116" cy="-168" />
            <line x2="48" y1="-80" y2="-80" x1="112" />
            <line x2="48" y1="-64" y2="-80" x1="48" />
            <line x2="48" y1="-192" y2="-176" x1="48" />
            <arc ex="48" ey="-176" sx="48" sy="-80" r="56" cx="16" cy="-128" />
        </blockdef>
        <blockdef name="or2">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-64" y2="-64" x1="0" />
            <line x2="64" y1="-128" y2="-128" x1="0" />
            <line x2="192" y1="-96" y2="-96" x1="256" />
            <arc ex="192" ey="-96" sx="112" sy="-48" r="88" cx="116" cy="-136" />
            <arc ex="48" ey="-144" sx="48" sy="-48" r="56" cx="16" cy="-96" />
            <line x2="48" y1="-144" y2="-144" x1="112" />
            <arc ex="112" ey="-144" sx="192" sy="-96" r="88" cx="116" cy="-56" />
            <line x2="48" y1="-48" y2="-48" x1="112" />
        </blockdef>
        <blockdef name="or4">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="48" y1="-64" y2="-64" x1="0" />
            <line x2="64" y1="-128" y2="-128" x1="0" />
            <line x2="64" y1="-192" y2="-192" x1="0" />
            <line x2="48" y1="-256" y2="-256" x1="0" />
            <line x2="192" y1="-160" y2="-160" x1="256" />
            <arc ex="112" ey="-208" sx="192" sy="-160" r="88" cx="116" cy="-120" />
            <line x2="48" y1="-208" y2="-208" x1="112" />
            <line x2="48" y1="-112" y2="-112" x1="112" />
            <line x2="48" y1="-256" y2="-208" x1="48" />
            <line x2="48" y1="-64" y2="-112" x1="48" />
            <arc ex="48" ey="-208" sx="48" sy="-112" r="56" cx="16" cy="-160" />
            <arc ex="192" ey="-160" sx="112" sy="-112" r="88" cx="116" cy="-200" />
        </blockdef>
        <blockdef name="xnor2">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-64" y2="-64" x1="0" />
            <line x2="60" y1="-128" y2="-128" x1="0" />
            <arc ex="44" ey="-144" sx="48" sy="-48" r="56" cx="16" cy="-96" />
            <arc ex="64" ey="-144" sx="64" sy="-48" r="56" cx="32" cy="-96" />
            <line x2="64" y1="-144" y2="-144" x1="128" />
            <line x2="64" y1="-48" y2="-48" x1="128" />
            <arc ex="128" ey="-144" sx="208" sy="-96" r="88" cx="132" cy="-56" />
            <arc ex="208" ey="-96" sx="128" sy="-48" r="88" cx="132" cy="-136" />
            <circle r="8" cx="220" cy="-96" />
            <line x2="256" y1="-96" y2="-96" x1="228" />
            <line x2="60" y1="-28" y2="-28" x1="60" />
        </blockdef>
        <blockdef name="xor3">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="48" y1="-64" y2="-64" x1="0" />
            <line x2="72" y1="-128" y2="-128" x1="0" />
            <line x2="48" y1="-192" y2="-192" x1="0" />
            <line x2="208" y1="-128" y2="-128" x1="256" />
            <arc ex="48" ey="-176" sx="48" sy="-80" r="56" cx="16" cy="-128" />
            <arc ex="64" ey="-176" sx="64" sy="-80" r="56" cx="32" cy="-128" />
            <arc ex="128" ey="-176" sx="208" sy="-128" r="88" cx="132" cy="-88" />
            <line x2="48" y1="-64" y2="-80" x1="48" />
            <line x2="48" y1="-192" y2="-176" x1="48" />
            <line x2="64" y1="-80" y2="-80" x1="128" />
            <line x2="64" y1="-176" y2="-176" x1="128" />
            <arc ex="208" ey="-128" sx="128" sy="-80" r="88" cx="132" cy="-168" />
        </blockdef>
        <blockdef name="and2b1">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-48" y2="-144" x1="64" />
            <line x2="144" y1="-144" y2="-144" x1="64" />
            <line x2="64" y1="-48" y2="-48" x1="144" />
            <arc ex="144" ey="-144" sx="144" sy="-48" r="48" cx="144" cy="-96" />
            <line x2="192" y1="-96" y2="-96" x1="256" />
            <line x2="64" y1="-128" y2="-128" x1="0" />
            <line x2="40" y1="-64" y2="-64" x1="0" />
            <circle r="12" cx="52" cy="-64" />
        </blockdef>
        <blockdef name="and2b2">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="40" y1="-64" y2="-64" x1="0" />
            <circle r="12" cx="52" cy="-64" />
            <line x2="40" y1="-128" y2="-128" x1="0" />
            <circle r="12" cx="52" cy="-128" />
            <line x2="192" y1="-96" y2="-96" x1="256" />
            <arc ex="144" ey="-144" sx="144" sy="-48" r="48" cx="144" cy="-96" />
            <line x2="64" y1="-48" y2="-144" x1="64" />
            <line x2="64" y1="-48" y2="-48" x1="144" />
            <line x2="144" y1="-144" y2="-144" x1="64" />
        </blockdef>
        <blockdef name="xor2">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-64" y2="-64" x1="0" />
            <line x2="60" y1="-128" y2="-128" x1="0" />
            <line x2="208" y1="-96" y2="-96" x1="256" />
            <arc ex="44" ey="-144" sx="48" sy="-48" r="56" cx="16" cy="-96" />
            <arc ex="64" ey="-144" sx="64" sy="-48" r="56" cx="32" cy="-96" />
            <line x2="64" y1="-144" y2="-144" x1="128" />
            <line x2="64" y1="-48" y2="-48" x1="128" />
            <arc ex="128" ey="-144" sx="208" sy="-96" r="88" cx="132" cy="-56" />
            <arc ex="208" ey="-96" sx="128" sy="-48" r="88" cx="132" cy="-136" />
        </blockdef>
        <blockdef name="inv">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-32" x1="0" />
            <line x2="160" y1="-32" y2="-32" x1="224" />
            <line x2="128" y1="-64" y2="-32" x1="64" />
            <line x2="64" y1="-32" y2="0" x1="128" />
            <line x2="64" y1="0" y2="-64" x1="64" />
            <circle r="16" cx="144" cy="-32" />
        </blockdef>
        <block symbolname="or3" name="XLXI_1">
            <blockpin signalname="inp_C" name="I0" />
            <blockpin signalname="inp_A" name="I1" />
            <blockpin signalname="XLXN_5" name="I2" />
            <blockpin signalname="a" name="O" />
        </block>
        <block symbolname="or2b1" name="XLXI_2">
            <blockpin signalname="inp_B" name="I0" />
            <blockpin signalname="XLXN_16" name="I1" />
            <blockpin signalname="b" name="O" />
        </block>
        <block symbolname="or3b1" name="XLXI_3">
            <blockpin signalname="inp_C" name="I0" />
            <blockpin signalname="inp_D" name="I1" />
            <blockpin signalname="inp_B" name="I2" />
            <blockpin signalname="c" name="O" />
        </block>
        <block symbolname="or3" name="XLXI_4">
            <blockpin signalname="XLXN_25" name="I0" />
            <blockpin signalname="inp_A" name="I1" />
            <blockpin signalname="XLXN_70" name="I2" />
            <blockpin signalname="d" name="O" />
        </block>
        <block symbolname="or2" name="XLXI_5">
            <blockpin signalname="XLXN_36" name="I0" />
            <blockpin signalname="XLXN_35" name="I1" />
            <blockpin signalname="e" name="O" />
        </block>
        <block symbolname="or4" name="XLXI_6">
            <blockpin signalname="XLXN_40" name="I0" />
            <blockpin signalname="XLXN_39" name="I1" />
            <blockpin signalname="XLXN_38" name="I2" />
            <blockpin signalname="inp_A" name="I3" />
            <blockpin signalname="f" name="O" />
        </block>
        <block symbolname="or3" name="XLXI_7">
            <blockpin signalname="XLXN_47" name="I0" />
            <blockpin signalname="XLXN_46" name="I1" />
            <blockpin signalname="inp_A" name="I2" />
            <blockpin signalname="g" name="O" />
        </block>
        <block symbolname="xnor2" name="XLXI_8">
            <blockpin signalname="inp_D" name="I0" />
            <blockpin signalname="inp_B" name="I1" />
            <blockpin signalname="XLXN_5" name="O" />
        </block>
        <block symbolname="xnor2" name="XLXI_9">
            <blockpin signalname="inp_D" name="I0" />
            <blockpin signalname="inp_C" name="I1" />
            <blockpin signalname="XLXN_16" name="O" />
        </block>
        <block symbolname="and2b1" name="XLXI_11">
            <blockpin signalname="inp_D" name="I0" />
            <blockpin signalname="inp_C" name="I1" />
            <blockpin signalname="XLXN_25" name="O" />
        </block>
        <block symbolname="and2b1" name="XLXI_13">
            <blockpin signalname="inp_D" name="I0" />
            <blockpin signalname="inp_C" name="I1" />
            <blockpin signalname="XLXN_36" name="O" />
        </block>
        <block symbolname="and2b1" name="XLXI_14">
            <blockpin signalname="inp_C" name="I0" />
            <blockpin signalname="inp_B" name="I1" />
            <blockpin signalname="XLXN_38" name="O" />
        </block>
        <block symbolname="and2b1" name="XLXI_15">
            <blockpin signalname="inp_D" name="I0" />
            <blockpin signalname="inp_B" name="I1" />
            <blockpin signalname="XLXN_39" name="O" />
        </block>
        <block symbolname="and2b2" name="XLXI_16">
            <blockpin signalname="inp_D" name="I0" />
            <blockpin signalname="inp_C" name="I1" />
            <blockpin signalname="XLXN_40" name="O" />
        </block>
        <block symbolname="xor2" name="XLXI_17">
            <blockpin signalname="inp_C" name="I0" />
            <blockpin signalname="inp_B" name="I1" />
            <blockpin signalname="XLXN_46" name="O" />
        </block>
        <block symbolname="and2b1" name="XLXI_18">
            <blockpin signalname="inp_D" name="I0" />
            <blockpin signalname="inp_C" name="I1" />
            <blockpin signalname="XLXN_47" name="O" />
        </block>
        <block symbolname="and2b2" name="XLXI_19">
            <blockpin signalname="inp_D" name="I0" />
            <blockpin signalname="inp_B" name="I1" />
            <blockpin signalname="XLXN_35" name="O" />
        </block>
        <block symbolname="inv" name="XLXI_21">
            <blockpin signalname="inp_C" name="I" />
            <blockpin signalname="XLXN_63" name="O" />
        </block>
        <block symbolname="xor3" name="XLXI_23">
            <blockpin signalname="inp_D" name="I0" />
            <blockpin signalname="XLXN_63" name="I1" />
            <blockpin signalname="inp_B" name="I2" />
            <blockpin signalname="XLXN_70" name="O" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="2720" height="1760">
        <instance x="2192" y="288" name="XLXI_1" orien="R0" />
        <instance x="2192" y="480" name="XLXI_2" orien="R0" />
        <instance x="2240" y="1472" name="XLXI_6" orien="R0" />
        <instance x="2224" y="1168" name="XLXI_5" orien="R0" />
        <instance x="2208" y="976" name="XLXI_4" orien="R0" />
        <instance x="2192" y="736" name="XLXI_3" orien="R0" />
        <instance x="1664" y="208" name="XLXI_8" orien="R0" />
        <instance x="1680" y="432" name="XLXI_9" orien="R0" />
        <instance x="1344" y="1232" name="XLXI_13" orien="R0" />
        <instance x="1328" y="1664" name="XLXI_17" orien="R0" />
        <instance x="1344" y="1792" name="XLXI_18" orien="R0" />
        <branch name="inp_D">
            <wire x2="256" y1="288" y2="288" x1="160" />
            <wire x2="560" y1="288" y2="288" x1="256" />
            <wire x2="896" y1="288" y2="288" x1="560" />
            <wire x2="912" y1="288" y2="288" x1="896" />
            <wire x2="896" y1="288" y2="1024" x1="896" />
            <wire x2="1120" y1="1024" y2="1024" x1="896" />
            <wire x2="1120" y1="1024" y2="1040" x1="1120" />
            <wire x2="1344" y1="1040" y2="1040" x1="1120" />
            <wire x2="896" y1="1024" y2="1168" x1="896" />
            <wire x2="1344" y1="1168" y2="1168" x1="896" />
            <wire x2="560" y1="288" y2="1392" x1="560" />
            <wire x2="1648" y1="1392" y2="1392" x1="560" />
            <wire x2="1760" y1="1392" y2="1392" x1="1648" />
            <wire x2="1648" y1="1392" y2="1536" x1="1648" />
            <wire x2="1840" y1="1536" y2="1536" x1="1648" />
            <wire x2="256" y1="288" y2="1728" x1="256" />
            <wire x2="1344" y1="1728" y2="1728" x1="256" />
            <wire x2="912" y1="144" y2="288" x1="912" />
            <wire x2="1376" y1="144" y2="144" x1="912" />
            <wire x2="1552" y1="144" y2="144" x1="1376" />
            <wire x2="1664" y1="144" y2="144" x1="1552" />
            <wire x2="1552" y1="144" y2="368" x1="1552" />
            <wire x2="1680" y1="368" y2="368" x1="1552" />
            <wire x2="1376" y1="144" y2="608" x1="1376" />
            <wire x2="1728" y1="608" y2="608" x1="1376" />
            <wire x2="2192" y1="608" y2="608" x1="1728" />
            <wire x2="1728" y1="608" y2="848" x1="1728" />
            <wire x2="1728" y1="848" y2="960" x1="1728" />
            <wire x2="1840" y1="960" y2="960" x1="1728" />
            <wire x2="1792" y1="848" y2="848" x1="1728" />
        </branch>
        <branch name="XLXN_5">
            <wire x2="2048" y1="112" y2="112" x1="1920" />
            <wire x2="2048" y1="96" y2="112" x1="2048" />
            <wire x2="2192" y1="96" y2="96" x1="2048" />
        </branch>
        <iomarker fontsize="28" x="176" y="16" name="inp_A" orien="R180" />
        <iomarker fontsize="28" x="160" y="80" name="inp_B" orien="R180" />
        <iomarker fontsize="28" x="160" y="224" name="inp_C" orien="R180" />
        <iomarker fontsize="28" x="160" y="288" name="inp_D" orien="R180" />
        <branch name="a">
            <wire x2="2480" y1="160" y2="160" x1="2448" />
        </branch>
        <iomarker fontsize="28" x="2480" y="160" name="a" orien="R0" />
        <branch name="b">
            <wire x2="2480" y1="384" y2="384" x1="2448" />
        </branch>
        <iomarker fontsize="28" x="2480" y="384" name="b" orien="R0" />
        <branch name="c">
            <wire x2="2480" y1="608" y2="608" x1="2448" />
        </branch>
        <iomarker fontsize="28" x="2480" y="608" name="c" orien="R0" />
        <branch name="d">
            <wire x2="2496" y1="848" y2="848" x1="2464" />
        </branch>
        <iomarker fontsize="28" x="2496" y="848" name="d" orien="R0" />
        <branch name="e">
            <wire x2="2512" y1="1072" y2="1072" x1="2480" />
        </branch>
        <iomarker fontsize="28" x="2512" y="1072" name="e" orien="R0" />
        <branch name="f">
            <wire x2="2528" y1="1312" y2="1312" x1="2496" />
        </branch>
        <iomarker fontsize="28" x="2528" y="1312" name="f" orien="R0" />
        <branch name="g">
            <wire x2="2544" y1="1648" y2="1648" x1="2496" />
        </branch>
        <branch name="XLXN_16">
            <wire x2="2064" y1="336" y2="336" x1="1936" />
            <wire x2="2064" y1="336" y2="352" x1="2064" />
            <wire x2="2192" y1="352" y2="352" x1="2064" />
        </branch>
        <instance x="1840" y="1024" name="XLXI_11" orien="R0" />
        <branch name="XLXN_25">
            <wire x2="2208" y1="928" y2="928" x1="2096" />
            <wire x2="2208" y1="912" y2="928" x1="2208" />
        </branch>
        <branch name="inp_C">
            <wire x2="320" y1="224" y2="224" x1="160" />
            <wire x2="496" y1="224" y2="224" x1="320" />
            <wire x2="688" y1="224" y2="224" x1="496" />
            <wire x2="1088" y1="224" y2="224" x1="688" />
            <wire x2="1088" y1="224" y2="1104" x1="1088" />
            <wire x2="1344" y1="1104" y2="1104" x1="1088" />
            <wire x2="1200" y1="224" y2="224" x1="1088" />
            <wire x2="1200" y1="224" y2="800" x1="1200" />
            <wire x2="1520" y1="800" y2="800" x1="1200" />
            <wire x2="1536" y1="800" y2="800" x1="1520" />
            <wire x2="1520" y1="800" y2="896" x1="1520" />
            <wire x2="1840" y1="896" y2="896" x1="1520" />
            <wire x2="1312" y1="224" y2="224" x1="1200" />
            <wire x2="1312" y1="224" y2="672" x1="1312" />
            <wire x2="2192" y1="672" y2="672" x1="1312" />
            <wire x2="1600" y1="224" y2="224" x1="1312" />
            <wire x2="2192" y1="224" y2="224" x1="1600" />
            <wire x2="1600" y1="224" y2="304" x1="1600" />
            <wire x2="1680" y1="304" y2="304" x1="1600" />
            <wire x2="688" y1="224" y2="1232" x1="688" />
            <wire x2="1776" y1="1232" y2="1232" x1="688" />
            <wire x2="496" y1="224" y2="1472" x1="496" />
            <wire x2="1840" y1="1472" y2="1472" x1="496" />
            <wire x2="320" y1="224" y2="1600" x1="320" />
            <wire x2="1216" y1="1600" y2="1600" x1="320" />
            <wire x2="1328" y1="1600" y2="1600" x1="1216" />
            <wire x2="1216" y1="1600" y2="1664" x1="1216" />
            <wire x2="1344" y1="1664" y2="1664" x1="1216" />
        </branch>
        <instance x="1344" y="1104" name="XLXI_19" orien="R0" />
        <branch name="XLXN_35">
            <wire x2="1904" y1="1008" y2="1008" x1="1600" />
            <wire x2="1904" y1="1008" y2="1040" x1="1904" />
            <wire x2="2224" y1="1040" y2="1040" x1="1904" />
        </branch>
        <branch name="XLXN_36">
            <wire x2="1904" y1="1136" y2="1136" x1="1600" />
            <wire x2="1904" y1="1104" y2="1136" x1="1904" />
            <wire x2="2224" y1="1104" y2="1104" x1="1904" />
        </branch>
        <iomarker fontsize="28" x="2544" y="1648" name="g" orien="R0" />
        <instance x="2240" y="1776" name="XLXI_7" orien="R0" />
        <instance x="1840" y="1600" name="XLXI_16" orien="R0" />
        <instance x="1760" y="1456" name="XLXI_15" orien="R0" />
        <instance x="1776" y="1296" name="XLXI_14" orien="R0" />
        <branch name="XLXN_38">
            <wire x2="2128" y1="1200" y2="1200" x1="2032" />
            <wire x2="2128" y1="1200" y2="1280" x1="2128" />
            <wire x2="2240" y1="1280" y2="1280" x1="2128" />
        </branch>
        <branch name="XLXN_39">
            <wire x2="2128" y1="1360" y2="1360" x1="2016" />
            <wire x2="2128" y1="1344" y2="1360" x1="2128" />
            <wire x2="2240" y1="1344" y2="1344" x1="2128" />
        </branch>
        <branch name="XLXN_40">
            <wire x2="2240" y1="1504" y2="1504" x1="2096" />
            <wire x2="2240" y1="1408" y2="1504" x1="2240" />
        </branch>
        <branch name="XLXN_46">
            <wire x2="1584" y1="1568" y2="1616" x1="1584" />
            <wire x2="1904" y1="1616" y2="1616" x1="1584" />
            <wire x2="1904" y1="1616" y2="1648" x1="1904" />
            <wire x2="2240" y1="1648" y2="1648" x1="1904" />
        </branch>
        <branch name="XLXN_47">
            <wire x2="1920" y1="1696" y2="1696" x1="1600" />
            <wire x2="1920" y1="1696" y2="1712" x1="1920" />
            <wire x2="2240" y1="1712" y2="1712" x1="1920" />
        </branch>
        <branch name="inp_B">
            <wire x2="384" y1="80" y2="80" x1="160" />
            <wire x2="608" y1="80" y2="80" x1="384" />
            <wire x2="720" y1="80" y2="80" x1="608" />
            <wire x2="800" y1="80" y2="80" x1="720" />
            <wire x2="1168" y1="80" y2="80" x1="800" />
            <wire x2="1440" y1="80" y2="80" x1="1168" />
            <wire x2="1520" y1="80" y2="80" x1="1440" />
            <wire x2="1664" y1="80" y2="80" x1="1520" />
            <wire x2="1520" y1="80" y2="416" x1="1520" />
            <wire x2="2192" y1="416" y2="416" x1="1520" />
            <wire x2="1440" y1="80" y2="544" x1="1440" />
            <wire x2="2192" y1="544" y2="544" x1="1440" />
            <wire x2="1168" y1="80" y2="720" x1="1168" />
            <wire x2="1792" y1="720" y2="720" x1="1168" />
            <wire x2="800" y1="80" y2="976" x1="800" />
            <wire x2="1344" y1="976" y2="976" x1="800" />
            <wire x2="720" y1="80" y2="128" x1="720" />
            <wire x2="1648" y1="128" y2="128" x1="720" />
            <wire x2="1648" y1="128" y2="1168" x1="1648" />
            <wire x2="1776" y1="1168" y2="1168" x1="1648" />
            <wire x2="608" y1="80" y2="1328" x1="608" />
            <wire x2="1760" y1="1328" y2="1328" x1="608" />
            <wire x2="384" y1="80" y2="1536" x1="384" />
            <wire x2="1328" y1="1536" y2="1536" x1="384" />
        </branch>
        <instance x="1536" y="832" name="XLXI_21" orien="R0" />
        <branch name="XLXN_63">
            <wire x2="1776" y1="800" y2="800" x1="1760" />
            <wire x2="1776" y1="784" y2="800" x1="1776" />
            <wire x2="1792" y1="784" y2="784" x1="1776" />
        </branch>
        <instance x="1792" y="912" name="XLXI_23" orien="R0" />
        <branch name="inp_A">
            <wire x2="1952" y1="16" y2="16" x1="176" />
            <wire x2="1952" y1="16" y2="80" x1="1952" />
            <wire x2="2192" y1="80" y2="80" x1="1952" />
            <wire x2="2192" y1="80" y2="768" x1="2192" />
            <wire x2="2192" y1="768" y2="848" x1="2192" />
            <wire x2="2208" y1="848" y2="848" x1="2192" />
            <wire x2="1984" y1="16" y2="16" x1="1952" />
            <wire x2="2656" y1="16" y2="16" x1="1984" />
            <wire x2="2656" y1="16" y2="1568" x1="2656" />
            <wire x2="1984" y1="16" y2="160" x1="1984" />
            <wire x2="2192" y1="160" y2="160" x1="1984" />
            <wire x2="2176" y1="768" y2="1216" x1="2176" />
            <wire x2="2240" y1="1216" y2="1216" x1="2176" />
            <wire x2="2192" y1="768" y2="768" x1="2176" />
            <wire x2="2240" y1="1568" y2="1584" x1="2240" />
            <wire x2="2656" y1="1568" y2="1568" x1="2240" />
        </branch>
        <branch name="XLXN_70">
            <wire x2="2208" y1="784" y2="784" x1="2048" />
        </branch>
    </sheet>
</drawing>