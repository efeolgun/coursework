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
        <signal name="XLXN_6" />
        <signal name="gra5" />
        <signal name="gra4" />
        <signal name="gra3" />
        <signal name="gra2" />
        <signal name="gra1" />
        <signal name="gra0" />
        <signal name="bcd13" />
        <signal name="bcd12" />
        <signal name="bcd11" />
        <signal name="bcd10" />
        <signal name="bcd03" />
        <signal name="bcd02" />
        <signal name="bcd01" />
        <signal name="bcd00" />
        <port polarity="Input" name="gra5" />
        <port polarity="Input" name="gra4" />
        <port polarity="Input" name="gra3" />
        <port polarity="Input" name="gra2" />
        <port polarity="Input" name="gra1" />
        <port polarity="Input" name="gra0" />
        <port polarity="Output" name="bcd13" />
        <port polarity="Output" name="bcd12" />
        <port polarity="Output" name="bcd11" />
        <port polarity="Output" name="bcd10" />
        <port polarity="Output" name="bcd03" />
        <port polarity="Output" name="bcd02" />
        <port polarity="Output" name="bcd01" />
        <port polarity="Output" name="bcd00" />
        <blockdef name="gray_binary">
            <timestamp>2023-11-26T21:42:55</timestamp>
            <rect width="256" x="64" y="-384" height="384" />
            <line x2="0" y1="-352" y2="-352" x1="64" />
            <line x2="0" y1="-288" y2="-288" x1="64" />
            <line x2="0" y1="-224" y2="-224" x1="64" />
            <line x2="0" y1="-160" y2="-160" x1="64" />
            <line x2="0" y1="-96" y2="-96" x1="64" />
            <line x2="0" y1="-32" y2="-32" x1="64" />
            <line x2="384" y1="-352" y2="-352" x1="320" />
            <line x2="384" y1="-288" y2="-288" x1="320" />
            <line x2="384" y1="-224" y2="-224" x1="320" />
            <line x2="384" y1="-160" y2="-160" x1="320" />
            <line x2="384" y1="-96" y2="-96" x1="320" />
            <line x2="384" y1="-32" y2="-32" x1="320" />
        </blockdef>
        <blockdef name="double_dabble">
            <timestamp>2023-11-27T18:29:25</timestamp>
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
        <block symbolname="gray_binary" name="XLXI_1">
            <blockpin signalname="gra5" name="gra5" />
            <blockpin signalname="gra4" name="gra4" />
            <blockpin signalname="gra3" name="gra3" />
            <blockpin signalname="gra2" name="gra2" />
            <blockpin signalname="gra1" name="gra1" />
            <blockpin signalname="gra0" name="gra0" />
            <blockpin signalname="XLXN_1" name="bin5" />
            <blockpin signalname="XLXN_2" name="bin4" />
            <blockpin signalname="XLXN_3" name="bin3" />
            <blockpin signalname="XLXN_4" name="bin2" />
            <blockpin signalname="XLXN_5" name="bin1" />
            <blockpin signalname="XLXN_6" name="bin0" />
        </block>
        <block symbolname="double_dabble" name="XLXI_2">
            <blockpin signalname="XLXN_4" name="d" />
            <blockpin signalname="XLXN_5" name="e" />
            <blockpin signalname="XLXN_1" name="a" />
            <blockpin signalname="XLXN_2" name="b" />
            <blockpin signalname="XLXN_3" name="c" />
            <blockpin signalname="XLXN_6" name="f" />
            <blockpin signalname="bcd13" name="bcd13" />
            <blockpin signalname="bcd12" name="bcd12" />
            <blockpin signalname="bcd11" name="bcd11" />
            <blockpin signalname="bcd10" name="bcd10" />
            <blockpin signalname="bcd03" name="bcd03" />
            <blockpin signalname="bcd02" name="bcd02" />
            <blockpin signalname="bcd01" name="bcd01" />
            <blockpin signalname="bcd00" name="bcd00" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="1760" height="1360">
        <instance x="480" y="784" name="XLXI_1" orien="R0">
        </instance>
        <instance x="1056" y="832" name="XLXI_2" orien="R0">
        </instance>
        <branch name="XLXN_1">
            <wire x2="960" y1="432" y2="432" x1="864" />
            <wire x2="960" y1="432" y2="512" x1="960" />
            <wire x2="1056" y1="512" y2="512" x1="960" />
        </branch>
        <branch name="XLXN_2">
            <wire x2="944" y1="496" y2="496" x1="864" />
            <wire x2="944" y1="496" y2="592" x1="944" />
            <wire x2="1056" y1="592" y2="592" x1="944" />
        </branch>
        <branch name="XLXN_3">
            <wire x2="928" y1="560" y2="560" x1="864" />
            <wire x2="928" y1="560" y2="672" x1="928" />
            <wire x2="1056" y1="672" y2="672" x1="928" />
        </branch>
        <branch name="XLXN_4">
            <wire x2="912" y1="624" y2="624" x1="864" />
            <wire x2="912" y1="352" y2="624" x1="912" />
            <wire x2="1056" y1="352" y2="352" x1="912" />
        </branch>
        <branch name="XLXN_5">
            <wire x2="976" y1="688" y2="688" x1="864" />
            <wire x2="976" y1="432" y2="688" x1="976" />
            <wire x2="1056" y1="432" y2="432" x1="976" />
        </branch>
        <branch name="XLXN_6">
            <wire x2="1056" y1="752" y2="752" x1="864" />
        </branch>
        <branch name="gra5">
            <wire x2="480" y1="432" y2="432" x1="448" />
        </branch>
        <iomarker fontsize="28" x="448" y="432" name="gra5" orien="R180" />
        <branch name="gra4">
            <wire x2="480" y1="496" y2="496" x1="448" />
        </branch>
        <iomarker fontsize="28" x="448" y="496" name="gra4" orien="R180" />
        <branch name="gra3">
            <wire x2="480" y1="560" y2="560" x1="448" />
        </branch>
        <iomarker fontsize="28" x="448" y="560" name="gra3" orien="R180" />
        <branch name="gra2">
            <wire x2="480" y1="624" y2="624" x1="448" />
        </branch>
        <iomarker fontsize="28" x="448" y="624" name="gra2" orien="R180" />
        <branch name="gra1">
            <wire x2="480" y1="688" y2="688" x1="448" />
        </branch>
        <iomarker fontsize="28" x="448" y="688" name="gra1" orien="R180" />
        <branch name="gra0">
            <wire x2="480" y1="752" y2="752" x1="448" />
        </branch>
        <iomarker fontsize="28" x="448" y="752" name="gra0" orien="R180" />
        <branch name="bcd13">
            <wire x2="1472" y1="352" y2="352" x1="1440" />
        </branch>
        <iomarker fontsize="28" x="1472" y="352" name="bcd13" orien="R0" />
        <branch name="bcd12">
            <wire x2="1472" y1="416" y2="416" x1="1440" />
        </branch>
        <iomarker fontsize="28" x="1472" y="416" name="bcd12" orien="R0" />
        <branch name="bcd11">
            <wire x2="1472" y1="480" y2="480" x1="1440" />
        </branch>
        <iomarker fontsize="28" x="1472" y="480" name="bcd11" orien="R0" />
        <branch name="bcd10">
            <wire x2="1472" y1="544" y2="544" x1="1440" />
        </branch>
        <iomarker fontsize="28" x="1472" y="544" name="bcd10" orien="R0" />
        <branch name="bcd03">
            <wire x2="1472" y1="608" y2="608" x1="1440" />
        </branch>
        <iomarker fontsize="28" x="1472" y="608" name="bcd03" orien="R0" />
        <branch name="bcd02">
            <wire x2="1472" y1="672" y2="672" x1="1440" />
        </branch>
        <iomarker fontsize="28" x="1472" y="672" name="bcd02" orien="R0" />
        <branch name="bcd01">
            <wire x2="1472" y1="736" y2="736" x1="1440" />
        </branch>
        <iomarker fontsize="28" x="1472" y="736" name="bcd01" orien="R0" />
        <branch name="bcd00">
            <wire x2="1472" y1="800" y2="800" x1="1440" />
        </branch>
        <iomarker fontsize="28" x="1472" y="800" name="bcd00" orien="R0" />
    </sheet>
</drawing>