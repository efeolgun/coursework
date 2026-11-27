<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="artix7" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="XLXN_1" />
        <signal name="XLXN_2" />
        <signal name="XLXN_3" />
        <signal name="XLXN_4" />
        <signal name="XLXN_5" />
        <signal name="XLXN_8" />
        <signal name="XLXN_9" />
        <signal name="XLXN_10" />
        <signal name="gra5" />
        <signal name="gra4" />
        <signal name="gra3" />
        <signal name="gra2" />
        <signal name="gra1" />
        <signal name="gra0" />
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
        <port polarity="Input" name="gra5" />
        <port polarity="Input" name="gra4" />
        <port polarity="Input" name="gra3" />
        <port polarity="Input" name="gra2" />
        <port polarity="Input" name="gra1" />
        <port polarity="Input" name="gra0" />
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
        <blockdef name="gray_bcd">
            <timestamp>2023-11-27T18:54:29</timestamp>
            <rect width="256" x="64" y="-512" height="512" />
            <line x2="0" y1="-480" y2="-480" x1="64" />
            <line x2="0" y1="-400" y2="-400" x1="64" />
            <line x2="0" y1="-320" y2="-320" x1="64" />
            <line x2="0" y1="-240" y2="-240" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-80" y2="-80" x1="64" />
            <line x2="384" y1="-480" y2="-480" x1="320" />
            <line x2="384" y1="-416" y2="-416" x1="320" />
            <line x2="384" y1="-352" y2="-352" x1="320" />
            <line x2="384" y1="-288" y2="-288" x1="320" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="full_bcd_7seg">
            <timestamp>2023-11-27T22:9:3</timestamp>
            <rect width="256" x="64" y="-896" height="896" />
            <line x2="0" y1="-864" y2="-864" x1="64" />
            <line x2="0" y1="-752" y2="-752" x1="64" />
            <line x2="0" y1="-640" y2="-640" x1="64" />
            <line x2="0" y1="-528" y2="-528" x1="64" />
            <line x2="0" y1="-416" y2="-416" x1="64" />
            <line x2="0" y1="-304" y2="-304" x1="64" />
            <line x2="0" y1="-192" y2="-192" x1="64" />
            <line x2="0" y1="-80" y2="-80" x1="64" />
            <line x2="384" y1="-864" y2="-864" x1="320" />
            <line x2="384" y1="-800" y2="-800" x1="320" />
            <line x2="384" y1="-736" y2="-736" x1="320" />
            <line x2="384" y1="-672" y2="-672" x1="320" />
            <line x2="384" y1="-608" y2="-608" x1="320" />
            <line x2="384" y1="-544" y2="-544" x1="320" />
            <line x2="384" y1="-480" y2="-480" x1="320" />
            <line x2="384" y1="-416" y2="-416" x1="320" />
            <line x2="384" y1="-352" y2="-352" x1="320" />
            <line x2="384" y1="-288" y2="-288" x1="320" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <block symbolname="gray_bcd" name="XLXI_1">
            <blockpin signalname="gra5" name="gra5" />
            <blockpin signalname="gra4" name="gra4" />
            <blockpin signalname="gra3" name="gra3" />
            <blockpin signalname="gra2" name="gra2" />
            <blockpin signalname="gra1" name="gra1" />
            <blockpin signalname="gra0" name="gra0" />
            <blockpin signalname="XLXN_1" name="bcd13" />
            <blockpin signalname="XLXN_2" name="bcd12" />
            <blockpin signalname="XLXN_3" name="bcd11" />
            <blockpin signalname="XLXN_4" name="bcd10" />
            <blockpin signalname="XLXN_5" name="bcd03" />
            <blockpin signalname="XLXN_8" name="bcd02" />
            <blockpin signalname="XLXN_9" name="bcd01" />
            <blockpin signalname="XLXN_10" name="bcd00" />
        </block>
        <block symbolname="full_bcd_7seg" name="XLXI_2">
            <blockpin signalname="XLXN_1" name="bcd13" />
            <blockpin signalname="XLXN_2" name="bcd12" />
            <blockpin signalname="XLXN_3" name="bcd11" />
            <blockpin signalname="XLXN_4" name="bcd10" />
            <blockpin signalname="XLXN_5" name="bcd03" />
            <blockpin signalname="XLXN_10" name="bcd00" />
            <blockpin signalname="XLXN_9" name="bcd01" />
            <blockpin signalname="XLXN_8" name="bcd02" />
            <blockpin signalname="a1" name="a1" />
            <blockpin signalname="b1" name="b1" />
            <blockpin signalname="c1" name="c1" />
            <blockpin signalname="d1" name="d1" />
            <blockpin signalname="e1" name="e1" />
            <blockpin signalname="f1" name="f1" />
            <blockpin signalname="g1" name="g1" />
            <blockpin signalname="a0" name="a0" />
            <blockpin signalname="b0" name="b0" />
            <blockpin signalname="c0" name="c0" />
            <blockpin signalname="d0" name="d0" />
            <blockpin signalname="e0" name="e0" />
            <blockpin signalname="f0" name="f0" />
            <blockpin signalname="g0" name="g0" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="1760" height="1360">
        <instance x="400" y="864" name="XLXI_1" orien="R0">
        </instance>
        <instance x="1072" y="1040" name="XLXI_2" orien="R0">
        </instance>
        <branch name="XLXN_1">
            <wire x2="928" y1="384" y2="384" x1="784" />
            <wire x2="928" y1="176" y2="384" x1="928" />
            <wire x2="1072" y1="176" y2="176" x1="928" />
        </branch>
        <branch name="XLXN_2">
            <wire x2="944" y1="448" y2="448" x1="784" />
            <wire x2="944" y1="288" y2="448" x1="944" />
            <wire x2="1072" y1="288" y2="288" x1="944" />
        </branch>
        <branch name="XLXN_3">
            <wire x2="960" y1="512" y2="512" x1="784" />
            <wire x2="960" y1="400" y2="512" x1="960" />
            <wire x2="1072" y1="400" y2="400" x1="960" />
        </branch>
        <branch name="XLXN_4">
            <wire x2="976" y1="576" y2="576" x1="784" />
            <wire x2="976" y1="512" y2="576" x1="976" />
            <wire x2="1072" y1="512" y2="512" x1="976" />
        </branch>
        <branch name="XLXN_5">
            <wire x2="928" y1="640" y2="640" x1="784" />
            <wire x2="928" y1="624" y2="640" x1="928" />
            <wire x2="1072" y1="624" y2="624" x1="928" />
        </branch>
        <branch name="XLXN_8">
            <wire x2="928" y1="704" y2="704" x1="784" />
            <wire x2="928" y1="704" y2="960" x1="928" />
            <wire x2="1072" y1="960" y2="960" x1="928" />
        </branch>
        <branch name="XLXN_9">
            <wire x2="912" y1="768" y2="768" x1="784" />
            <wire x2="912" y1="768" y2="848" x1="912" />
            <wire x2="1072" y1="848" y2="848" x1="912" />
        </branch>
        <branch name="XLXN_10">
            <wire x2="944" y1="832" y2="832" x1="784" />
            <wire x2="944" y1="736" y2="832" x1="944" />
            <wire x2="1072" y1="736" y2="736" x1="944" />
        </branch>
        <branch name="gra5">
            <wire x2="400" y1="384" y2="384" x1="368" />
        </branch>
        <iomarker fontsize="28" x="368" y="384" name="gra5" orien="R180" />
        <branch name="gra4">
            <wire x2="400" y1="464" y2="464" x1="368" />
        </branch>
        <iomarker fontsize="28" x="368" y="464" name="gra4" orien="R180" />
        <branch name="gra3">
            <wire x2="400" y1="544" y2="544" x1="368" />
        </branch>
        <iomarker fontsize="28" x="368" y="544" name="gra3" orien="R180" />
        <branch name="gra2">
            <wire x2="400" y1="624" y2="624" x1="368" />
        </branch>
        <iomarker fontsize="28" x="368" y="624" name="gra2" orien="R180" />
        <branch name="gra1">
            <wire x2="400" y1="704" y2="704" x1="368" />
        </branch>
        <iomarker fontsize="28" x="368" y="704" name="gra1" orien="R180" />
        <branch name="gra0">
            <wire x2="400" y1="784" y2="784" x1="368" />
        </branch>
        <iomarker fontsize="28" x="368" y="784" name="gra0" orien="R180" />
        <branch name="a1">
            <wire x2="1488" y1="176" y2="176" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="176" name="a1" orien="R0" />
        <branch name="b1">
            <wire x2="1488" y1="240" y2="240" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="240" name="b1" orien="R0" />
        <branch name="c1">
            <wire x2="1488" y1="304" y2="304" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="304" name="c1" orien="R0" />
        <branch name="d1">
            <wire x2="1488" y1="368" y2="368" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="368" name="d1" orien="R0" />
        <branch name="e1">
            <wire x2="1488" y1="432" y2="432" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="432" name="e1" orien="R0" />
        <branch name="f1">
            <wire x2="1488" y1="496" y2="496" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="496" name="f1" orien="R0" />
        <branch name="g1">
            <wire x2="1488" y1="560" y2="560" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="560" name="g1" orien="R0" />
        <branch name="a0">
            <wire x2="1488" y1="624" y2="624" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="624" name="a0" orien="R0" />
        <branch name="b0">
            <wire x2="1488" y1="688" y2="688" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="688" name="b0" orien="R0" />
        <branch name="c0">
            <wire x2="1488" y1="752" y2="752" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="752" name="c0" orien="R0" />
        <branch name="d0">
            <wire x2="1488" y1="816" y2="816" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="816" name="d0" orien="R0" />
        <branch name="e0">
            <wire x2="1488" y1="880" y2="880" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="880" name="e0" orien="R0" />
        <branch name="f0">
            <wire x2="1488" y1="944" y2="944" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="944" name="f0" orien="R0" />
        <branch name="g0">
            <wire x2="1488" y1="1008" y2="1008" x1="1456" />
        </branch>
        <iomarker fontsize="28" x="1488" y="1008" name="g0" orien="R0" />
    </sheet>
</drawing>