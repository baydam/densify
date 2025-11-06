import QtQuick

ListModel {
    id: densifyModel
    ListElement {
        uid: "ldpi"
        label: "LDPI"
        multiplier: "0.75x"
        factor: 0.75
        width: 960
        height: 540
    }
    ListElement {
        uid: "mdpi"
        label: "BASE / MDPI"
        multiplier: "1x"
        factor: 1.0
        width: 1280
        height: 720
    }
    ListElement {
        uid: "tvdpi"
        label: "TVDPI"
        multiplier: "1.33x"
        factor: 1.33
        width: 1702
        height: 960
    }
    ListElement {
        uid: "hdpi"
        label: "HDPI"
        multiplier: "1.5x"
        factor: 1.5
        width: 1920
        height: 1080
    }
    ListElement {
        uid: "xhdpi"
        label: "RETINA / XHDPI"
        multiplier: "2x"
        factor: 2.0
        width: 2560
        height: 1440
    }
    ListElement {
        uid: "xxhdpi"
        label: "XXHDPI"
        multiplier: "3x"
        factor: 3.0
        width: 3840
        height: 2160
    }
    ListElement {
        uid: "xxxhdpi"
        label: "XXXHDPI"
        multiplier: "4x"
        factor: 4.0
        width: 5120
        height: 2880
    }
}
