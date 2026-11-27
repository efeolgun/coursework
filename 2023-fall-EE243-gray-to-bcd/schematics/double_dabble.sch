<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="artix7" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="bcd13" />
        <signal name="bcd12" />
        <signal name="XLXN_3" />
        <signal name="XLXN_4" />
        <signal name="XLXN_5" />
        <signal name="d" />
        <signal name="bcd11" />
        <signal name="XLXN_8" />
        <signal name="XLXN_9" />
        <signal name="XLXN_47" />
        <signal name="e" />
        <signal name="a" />
        <signal name="b" />
        <signal name="c" />
        <signal name="bcd10" />
        <signal name="bcd03" />
        <signal name="bcd02" />
        <signal name="bcd01" />
        <signal name="f" />
        <signal name="bcd00" />
        <port polarity="Output" name="bcd13" />
        <port polarity="Output" name="bcd12" />
        <port polarity="Input" name="d" />
        <port polarity="Output" name="bcd11" />
        <port polarity="Input" name="e" />
        <port polarity="Input" name="a" />
        <port polarity="Input" name="b" />
        <port polarity="Input" name="c" />
        <port polarity="Output" name="bcd10" />
        <port polarity="Output" name="bcd03" />
        <port polarity="Output" name="bcd02" />
        <port polarity="Output" name="bcd01" />
        <port polarity="Input" name="f" />
        <port polarity="Output" name="bcd00" />
        <blockdef name="dabble_adder">
            <timestamp>2023-11-27T13:42:12</timestamp>
            <rect width="256" x="64" y="-256" height="256" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="gnd">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-64" y2="-96" x1="64" />
            <line x2="52" y1="-48" y2="-48" x1="76" />
            <line x2="60" y1="-32" y2="-32" x1="68" />
            <line x2="40" y1="-64" y2="-64" x1="88" />
            <line x2="64" y1="-64" y2="-80" x1="64" />
            <line x2="64" y1="-128" y2="-96" x1="64" />
        </blockdef>
        <blockdef name="buf">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-32" x1="0" />
            <line x2="128" y1="-32" y2="-32" x1="224" />
            <line x2="128" y1="0" y2="-32" x1="64" />
            <line x2="64" y1="-32" y2="-64" x1="128" />
            <line x2="64" y1="-64" y2="0" x1="64" />
        </blockdef>
        <block symbolname="dabble_adder" name="XLXI_1">
            <blockpin signalname="bcd13" name="i3" />
            <blockpin signalname="a" name="i2" />
            <blockpin signalname="b" name="i1" />
            <blockpin signalname="c" name="i0" />
            <blockpin signalname="bcd12" name="o3" />
            <blockpin signalname="XLXN_3" name="o2" />
            <blockpin signalname="XLXN_4" name="o1" />
            <blockpin signalname="XLXN_5" name="o0" />
        </block>
        <block symbolname="dabble_adder" name="XLXI_2">
            <blockpin signalname="XLXN_3" name="i3" />
            <blockpin signalname="XLXN_4" name="i2" />
            <blockpin signalname="XLXN_5" name="i1" />
            <blockpin signalname="d" name="i0" />
            <blockpin signalname="bcd11" name="o3" />
            <blockpin signalname="XLXN_8" name="o2" />
            <blockpin signalname="XLXN_9" name="o1" />
            <blockpin signalname="XLXN_47" name="o0" />
        </block>
        <block symbolname="dabble_adder" name="XLXI_3">
            <blockpin signalname="XLXN_8" name="i3" />
            <blockpin signalname="XLXN_9" name="i2" />
            <blockpin signalname="XLXN_47" name="i1" />
            <blockpin signalname="e" name="i0" />
            <blockpin signalname="bcd10" name="o3" />
            <blockpin signalname="bcd03" name="o2" />
            <blockpin signalname="bcd02" name="o1" />
            <blockpin signalname="bcd01" name="o0" />
        </block>
        <block symbolname="gnd" name="XLXI_5">
            <blockpin signalname="bcd13" name="G" />
        </block>
        <block symbolname="buf" name="XLXI_6">
            <blockpin signalname="f" name="I" />
            <blockpin signalname="bcd00" name="O" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="1760" height="1360">
        <instance x="192" y="512" name="XLXI_1" orien="R0">
        </instance>
        <instance x="48" y="240" name="XLXI_5" orien="R0" />
        <branch name="bcd13">
            <wire x2="112" y1="48" y2="112" x1="112" />
            <wire x2="192" y1="48" y2="48" x1="112" />
            <wire x2="192" y1="48" y2="112" x1="192" />
            <wire x2="1600" y1="112" y2="112" x1="192" />
            <wire x2="192" y1="112" y2="112" x1="176" />
            <wire x2="176" y1="112" y2="288" x1="176" />
            <wire x2="192" y1="288" y2="288" x1="176" />
        </branch>
        <branch name="bcd12">
            <wire x2="1600" y1="288" y2="288" x1="576" />
        </branch>
        <branch name="XLXN_3">
            <wire x2="656" y1="352" y2="352" x1="576" />
            <wire x2="656" y1="352" y2="432" x1="656" />
            <wire x2="736" y1="432" y2="432" x1="656" />
        </branch>
        <branch name="XLXN_4">
            <wire x2="640" y1="416" y2="416" x1="576" />
            <wire x2="640" y1="416" y2="496" x1="640" />
            <wire x2="736" y1="496" y2="496" x1="640" />
        </branch>
        <branch name="XLXN_8">
            <wire x2="1184" y1="496" y2="496" x1="1120" />
            <wire x2="1184" y1="496" y2="576" x1="1184" />
            <wire x2="1232" y1="576" y2="576" x1="1184" />
        </branch>
        <instance x="736" y="656" name="XLXI_2" orien="R0">
        </instance>
        <branch name="XLXN_5">
            <wire x2="592" y1="480" y2="480" x1="576" />
            <wire x2="592" y1="480" y2="560" x1="592" />
            <wire x2="736" y1="560" y2="560" x1="592" />
        </branch>
        <branch name="d">
            <wire x2="736" y1="624" y2="624" x1="224" />
        </branch>
        <branch name="bcd11">
            <wire x2="1568" y1="432" y2="432" x1="1120" />
            <wire x2="1600" y1="432" y2="432" x1="1568" />
        </branch>
        <branch name="XLXN_9">
            <wire x2="1168" y1="560" y2="560" x1="1120" />
            <wire x2="1168" y1="560" y2="640" x1="1168" />
            <wire x2="1232" y1="640" y2="640" x1="1168" />
        </branch>
        <instance x="1232" y="800" name="XLXI_3" orien="R0">
        </instance>
        <branch name="XLXN_47">
            <wire x2="1152" y1="624" y2="624" x1="1120" />
            <wire x2="1152" y1="624" y2="704" x1="1152" />
            <wire x2="1232" y1="704" y2="704" x1="1152" />
        </branch>
        <branch name="e">
            <wire x2="1232" y1="768" y2="768" x1="224" />
        </branch>
        <branch name="a">
            <wire x2="192" y1="352" y2="352" x1="160" />
        </branch>
        <iomarker fontsize="28" x="160" y="352" name="a" orien="R180" />
        <branch name="b">
            <wire x2="192" y1="416" y2="416" x1="160" />
        </branch>
        <iomarker fontsize="28" x="160" y="416" name="b" orien="R180" />
        <branch name="c">
            <wire x2="192" y1="480" y2="480" x1="160" />
        </branch>
        <iomarker fontsize="28" x="160" y="480" name="c" orien="R180" />
        <iomarker fontsize="28" x="224" y="624" name="d" orien="R180" />
        <iomarker fontsize="28" x="224" y="768" name="e" orien="R180" />
        <iomarker fontsize="28" x="1600" y="112" name="bcd13" orien="R0" />
        <iomarker fontsize="28" x="1600" y="288" name="bcd12" orien="R0" />
        <iomarker fontsize="28" x="1600" y="432" name="bcd11" orien="R0" />
        <branch name="bcd10">
            <wire x2="1648" y1="576" y2="576" x1="1616" />
        </branch>
        <iomarker fontsize="28" x="1648" y="576" name="bcd10" orien="R0" />
        <branch name="bcd03">
            <wire x2="1648" y1="640" y2="640" x1="1616" />
        </branch>
        <iomarker fontsize="28" x="1648" y="640" name="bcd03" orien="R0" />
        <branch name="bcd02">
            <wire x2="1648" y1="704" y2="704" x1="1616" />
        </branch>
        <iomarker fontsize="28" x="1648" y="704" name="bcd02" orien="R0" />
        <branch name="bcd01">
            <wire x2="1648" y1="768" y2="768" x1="1616" />
        </branch>
        <iomarker fontsize="28" x="1648" y="768" name="bcd01" orien="R0" />
        <instance x="736" y="960" name="XLXI_6" orien="R0" />
        <branch name="f">
            <wire x2="736" y1="928" y2="928" x1="144" />
        </branch>
        <branch name="bcd00">
            <wire x2="1600" y1="928" y2="928" x1="960" />
        </branch>
        <iomarker fontsize="28" x="144" y="928" name="f" orien="R180" />
        <iomarker fontsize="28" x="1600" y="928" name="bcd00" orien="R0" />
    </sheet>
</drawing>