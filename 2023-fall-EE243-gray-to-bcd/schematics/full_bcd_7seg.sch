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
        <signal name="bcd11" />
        <signal name="bcd10" />
        <signal name="bcd03" />
        <signal name="bcd00" />
        <signal name="bcd01" />
        <signal name="bcd02" />
        <signal name="a1" />
        <signal name="b1" />
        <signal name="c1" />
        <signal name="d1" />
        <signal name="e1" />
        <signal name="f1" />
        <signal name="g1" />
        <signal name="a0" />
        <signal name="b0" />
        <signal name="c0" />
        <signal name="d0" />
        <signal name="e0" />
        <signal name="f0" />
        <signal name="g0" />
        <port polarity="Input" name="bcd13" />
        <port polarity="Input" name="bcd12" />
        <port polarity="Input" name="bcd11" />
        <port polarity="Input" name="bcd10" />
        <port polarity="Input" name="bcd03" />
        <port polarity="Input" name="bcd00" />
        <port polarity="Input" name="bcd01" />
        <port polarity="Input" name="bcd02" />
        <port polarity="Output" name="a1" />
        <port polarity="Output" name="b1" />
        <port polarity="Output" name="c1" />
        <port polarity="Output" name="d1" />
        <port polarity="Output" name="e1" />
        <port polarity="Output" name="f1" />
        <port polarity="Output" name="g1" />
        <port polarity="Output" name="a0" />
        <port polarity="Output" name="b0" />
        <port polarity="Output" name="c0" />
        <port polarity="Output" name="d0" />
        <port polarity="Output" name="e0" />
        <port polarity="Output" name="f0" />
        <port polarity="Output" name="g0" />
        <blockdef name="bcd_7seg">
            <timestamp>2023-11-27T21:37:55</timestamp>
            <rect width="256" x="64" y="-448" height="448" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-416" y2="-416" x1="320" />
            <line x2="384" y1="-352" y2="-352" x1="320" />
            <line x2="384" y1="-288" y2="-288" x1="320" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <block symbolname="bcd_7seg" name="XLXI_1">
            <blockpin signalname="bcd12" name="inp_B" />
            <blockpin signalname="bcd11" name="inp_C" />
            <blockpin signalname="bcd10" name="inp_D" />
            <blockpin signalname="bcd13" name="inp_A" />
            <blockpin signalname="a1" name="a" />
            <blockpin signalname="b1" name="b" />
            <blockpin signalname="c1" name="c" />
            <blockpin signalname="d1" name="d" />
            <blockpin signalname="e1" name="e" />
            <blockpin signalname="f1" name="f" />
            <blockpin signalname="g1" name="g" />
        </block>
        <block symbolname="bcd_7seg" name="XLXI_3">
            <blockpin signalname="bcd02" name="inp_B" />
            <blockpin signalname="bcd01" name="inp_C" />
            <blockpin signalname="bcd00" name="inp_D" />
            <blockpin signalname="bcd03" name="inp_A" />
            <blockpin signalname="a0" name="a" />
            <blockpin signalname="b0" name="b" />
            <blockpin signalname="c0" name="c" />
            <blockpin signalname="d0" name="d" />
            <blockpin signalname="e0" name="e" />
            <blockpin signalname="f0" name="f" />
            <blockpin signalname="g0" name="g" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="1760" height="1360">
        <instance x="704" y="1200" name="XLXI_3" orien="R0">
        </instance>
        <branch name="bcd03">
            <wire x2="176" y1="720" y2="720" x1="144" />
            <wire x2="176" y1="720" y2="1168" x1="176" />
            <wire x2="656" y1="1168" y2="1168" x1="176" />
            <wire x2="704" y1="1168" y2="1168" x1="656" />
        </branch>
        <branch name="bcd00">
            <wire x2="656" y1="1040" y2="1040" x1="336" />
            <wire x2="704" y1="1040" y2="1040" x1="656" />
        </branch>
        <branch name="bcd01">
            <wire x2="656" y1="912" y2="912" x1="352" />
            <wire x2="704" y1="912" y2="912" x1="656" />
        </branch>
        <branch name="bcd02">
            <wire x2="656" y1="784" y2="784" x1="336" />
            <wire x2="704" y1="784" y2="784" x1="656" />
        </branch>
        <instance x="656" y="592" name="XLXI_1" orien="R0">
        </instance>
        <branch name="bcd13">
            <wire x2="176" y1="112" y2="112" x1="144" />
            <wire x2="176" y1="112" y2="560" x1="176" />
            <wire x2="656" y1="560" y2="560" x1="176" />
        </branch>
        <branch name="bcd10">
            <wire x2="656" y1="432" y2="432" x1="336" />
        </branch>
        <branch name="bcd11">
            <wire x2="656" y1="304" y2="304" x1="352" />
        </branch>
        <branch name="bcd12">
            <wire x2="656" y1="176" y2="176" x1="336" />
        </branch>
        <branch name="a1">
            <wire x2="1456" y1="176" y2="176" x1="1040" />
        </branch>
        <branch name="b1">
            <wire x2="1456" y1="240" y2="240" x1="1040" />
        </branch>
        <branch name="c1">
            <wire x2="1456" y1="304" y2="304" x1="1040" />
        </branch>
        <branch name="d1">
            <wire x2="1456" y1="368" y2="368" x1="1040" />
        </branch>
        <branch name="e1">
            <wire x2="1456" y1="432" y2="432" x1="1040" />
        </branch>
        <branch name="f1">
            <wire x2="1456" y1="496" y2="496" x1="1040" />
        </branch>
        <branch name="g1">
            <wire x2="1472" y1="560" y2="560" x1="1040" />
        </branch>
        <branch name="a0">
            <wire x2="1472" y1="784" y2="784" x1="1088" />
        </branch>
        <branch name="b0">
            <wire x2="1488" y1="848" y2="848" x1="1088" />
        </branch>
        <branch name="c0">
            <wire x2="1472" y1="912" y2="912" x1="1088" />
        </branch>
        <branch name="d0">
            <wire x2="1472" y1="976" y2="976" x1="1088" />
        </branch>
        <branch name="e0">
            <wire x2="1472" y1="1040" y2="1040" x1="1088" />
        </branch>
        <branch name="f0">
            <wire x2="1472" y1="1104" y2="1104" x1="1088" />
        </branch>
        <branch name="g0">
            <wire x2="1472" y1="1168" y2="1168" x1="1088" />
        </branch>
        <iomarker fontsize="28" x="144" y="112" name="bcd13" orien="R180" />
        <iomarker fontsize="28" x="336" y="176" name="bcd12" orien="R180" />
        <iomarker fontsize="28" x="352" y="304" name="bcd11" orien="R180" />
        <iomarker fontsize="28" x="336" y="432" name="bcd10" orien="R180" />
        <iomarker fontsize="28" x="144" y="720" name="bcd03" orien="R180" />
        <iomarker fontsize="28" x="336" y="784" name="bcd02" orien="R180" />
        <iomarker fontsize="28" x="352" y="912" name="bcd01" orien="R180" />
        <iomarker fontsize="28" x="336" y="1040" name="bcd00" orien="R180" />
        <iomarker fontsize="28" x="1456" y="176" name="a1" orien="R0" />
        <iomarker fontsize="28" x="1456" y="240" name="b1" orien="R0" />
        <iomarker fontsize="28" x="1456" y="304" name="c1" orien="R0" />
        <iomarker fontsize="28" x="1456" y="368" name="d1" orien="R0" />
        <iomarker fontsize="28" x="1456" y="432" name="e1" orien="R0" />
        <iomarker fontsize="28" x="1456" y="496" name="f1" orien="R0" />
        <iomarker fontsize="28" x="1472" y="560" name="g1" orien="R0" />
        <iomarker fontsize="28" x="1472" y="784" name="a0" orien="R0" />
        <iomarker fontsize="28" x="1488" y="848" name="b0" orien="R0" />
        <iomarker fontsize="28" x="1472" y="912" name="c0" orien="R0" />
        <iomarker fontsize="28" x="1472" y="976" name="d0" orien="R0" />
        <iomarker fontsize="28" x="1472" y="1040" name="e0" orien="R0" />
        <iomarker fontsize="28" x="1472" y="1104" name="f0" orien="R0" />
        <iomarker fontsize="28" x="1472" y="1168" name="g0" orien="R0" />
    </sheet>
</drawing>