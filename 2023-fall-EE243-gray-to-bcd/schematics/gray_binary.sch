<?xml version="1.0" encoding="UTF-8"?>
<drawing version="7">
    <attr value="artix7" name="DeviceFamilyName">
        <trait delete="all:0" />
        <trait editname="all:0" />
        <trait edittrait="all:0" />
    </attr>
    <netlist>
        <signal name="gra5" />
        <signal name="bin5" />
        <signal name="gra4" />
        <signal name="XLXN_5" />
        <signal name="bin4" />
        <signal name="gra3" />
        <signal name="XLXN_8" />
        <signal name="bin3" />
        <signal name="gra2" />
        <signal name="XLXN_11" />
        <signal name="bin2" />
        <signal name="gra1" />
        <signal name="XLXN_14" />
        <signal name="bin1" />
        <signal name="gra0" />
        <signal name="bin0" />
        <port polarity="Input" name="gra5" />
        <port polarity="Output" name="bin5" />
        <port polarity="Input" name="gra4" />
        <port polarity="Output" name="bin4" />
        <port polarity="Input" name="gra3" />
        <port polarity="Output" name="bin3" />
        <port polarity="Input" name="gra2" />
        <port polarity="Output" name="bin2" />
        <port polarity="Input" name="gra1" />
        <port polarity="Output" name="bin1" />
        <port polarity="Input" name="gra0" />
        <port polarity="Output" name="bin0" />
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
        <blockdef name="buf">
            <timestamp>2000-1-1T10:10:10</timestamp>
            <line x2="64" y1="-32" y2="-32" x1="0" />
            <line x2="128" y1="-32" y2="-32" x1="224" />
            <line x2="128" y1="0" y2="-32" x1="64" />
            <line x2="64" y1="-32" y2="-64" x1="128" />
            <line x2="64" y1="-64" y2="0" x1="64" />
        </blockdef>
        <block symbolname="xor2" name="XLXI_1">
            <blockpin signalname="gra4" name="I0" />
            <blockpin signalname="gra5" name="I1" />
            <blockpin signalname="bin4" name="O" />
        </block>
        <block symbolname="xor2" name="XLXI_2">
            <blockpin signalname="gra3" name="I0" />
            <blockpin signalname="bin4" name="I1" />
            <blockpin signalname="bin3" name="O" />
        </block>
        <block symbolname="xor2" name="XLXI_3">
            <blockpin signalname="gra2" name="I0" />
            <blockpin signalname="bin3" name="I1" />
            <blockpin signalname="bin2" name="O" />
        </block>
        <block symbolname="xor2" name="XLXI_4">
            <blockpin signalname="gra1" name="I0" />
            <blockpin signalname="bin2" name="I1" />
            <blockpin signalname="bin1" name="O" />
        </block>
        <block symbolname="xor2" name="XLXI_5">
            <blockpin signalname="gra0" name="I0" />
            <blockpin signalname="bin1" name="I1" />
            <blockpin signalname="bin0" name="O" />
        </block>
        <block symbolname="buf" name="XLXI_6">
            <blockpin signalname="gra5" name="I" />
            <blockpin signalname="bin5" name="O" />
        </block>
    </netlist>
    <sheet sheetnum="1" width="1760" height="1360">
        <instance x="432" y="416" name="XLXI_1" orien="R0" />
        <instance x="608" y="656" name="XLXI_2" orien="R0" />
        <instance x="816" y="848" name="XLXI_3" orien="R0" />
        <instance x="1008" y="1024" name="XLXI_4" orien="R0" />
        <instance x="1232" y="1200" name="XLXI_5" orien="R0" />
        <instance x="1056" y="192" name="XLXI_6" orien="R0" />
        <branch name="gra5">
            <wire x2="352" y1="160" y2="160" x1="192" />
            <wire x2="1056" y1="160" y2="160" x1="352" />
            <wire x2="352" y1="160" y2="288" x1="352" />
            <wire x2="432" y1="288" y2="288" x1="352" />
        </branch>
        <branch name="bin5">
            <wire x2="1568" y1="160" y2="160" x1="1280" />
        </branch>
        <branch name="gra4">
            <wire x2="432" y1="352" y2="352" x1="208" />
        </branch>
        <branch name="bin4">
            <wire x2="528" y1="448" y2="528" x1="528" />
            <wire x2="608" y1="528" y2="528" x1="528" />
            <wire x2="784" y1="448" y2="448" x1="528" />
            <wire x2="784" y1="320" y2="320" x1="688" />
            <wire x2="1552" y1="320" y2="320" x1="784" />
            <wire x2="784" y1="320" y2="448" x1="784" />
        </branch>
        <branch name="gra3">
            <wire x2="608" y1="592" y2="592" x1="224" />
        </branch>
        <branch name="bin3">
            <wire x2="752" y1="640" y2="720" x1="752" />
            <wire x2="816" y1="720" y2="720" x1="752" />
            <wire x2="912" y1="640" y2="640" x1="752" />
            <wire x2="912" y1="560" y2="560" x1="864" />
            <wire x2="1552" y1="560" y2="560" x1="912" />
            <wire x2="912" y1="560" y2="640" x1="912" />
        </branch>
        <branch name="gra2">
            <wire x2="224" y1="800" y2="800" x1="128" />
            <wire x2="816" y1="784" y2="784" x1="224" />
            <wire x2="224" y1="784" y2="800" x1="224" />
        </branch>
        <branch name="bin2">
            <wire x2="928" y1="816" y2="896" x1="928" />
            <wire x2="1008" y1="896" y2="896" x1="928" />
            <wire x2="1104" y1="816" y2="816" x1="928" />
            <wire x2="1104" y1="752" y2="752" x1="1072" />
            <wire x2="1568" y1="752" y2="752" x1="1104" />
            <wire x2="1104" y1="752" y2="816" x1="1104" />
        </branch>
        <branch name="gra1">
            <wire x2="240" y1="944" y2="944" x1="112" />
            <wire x2="240" y1="944" y2="960" x1="240" />
            <wire x2="1008" y1="960" y2="960" x1="240" />
        </branch>
        <branch name="bin1">
            <wire x2="1168" y1="992" y2="1072" x1="1168" />
            <wire x2="1232" y1="1072" y2="1072" x1="1168" />
            <wire x2="1312" y1="992" y2="992" x1="1168" />
            <wire x2="1312" y1="928" y2="928" x1="1264" />
            <wire x2="1568" y1="928" y2="928" x1="1312" />
            <wire x2="1584" y1="928" y2="928" x1="1568" />
            <wire x2="1600" y1="928" y2="928" x1="1584" />
            <wire x2="1312" y1="928" y2="992" x1="1312" />
        </branch>
        <branch name="gra0">
            <wire x2="272" y1="1152" y2="1152" x1="160" />
            <wire x2="1232" y1="1136" y2="1136" x1="272" />
            <wire x2="272" y1="1136" y2="1152" x1="272" />
        </branch>
        <branch name="bin0">
            <wire x2="1616" y1="1104" y2="1104" x1="1488" />
        </branch>
        <iomarker fontsize="28" x="192" y="160" name="gra5" orien="R180" />
        <iomarker fontsize="28" x="208" y="352" name="gra4" orien="R180" />
        <iomarker fontsize="28" x="224" y="592" name="gra3" orien="R180" />
        <iomarker fontsize="28" x="128" y="800" name="gra2" orien="R180" />
        <iomarker fontsize="28" x="112" y="944" name="gra1" orien="R180" />
        <iomarker fontsize="28" x="160" y="1152" name="gra0" orien="R180" />
        <iomarker fontsize="28" x="1568" y="160" name="bin5" orien="R0" />
        <iomarker fontsize="28" x="1552" y="320" name="bin4" orien="R0" />
        <iomarker fontsize="28" x="1552" y="560" name="bin3" orien="R0" />
        <iomarker fontsize="28" x="1568" y="752" name="bin2" orien="R0" />
        <iomarker fontsize="28" x="1600" y="928" name="bin1" orien="R0" />
        <iomarker fontsize="28" x="1616" y="1104" name="bin0" orien="R0" />
    </sheet>
</drawing>