.pragma library

var rowsModel = [
    {
        id: "ldpi",
        label: "LDPI",
        multiplier: "0.75x",
        width: 960,
        height: 540
    },
    {
        id: "mdpi",
        label: "BASE / MDPI",
        multiplier: "1x",
        width: 1280,
        height: 720
    },
    {
        id: "tvdpi",
        label: "TVDPI",
        multiplier: "1.33x",
        width: 1702,
        height: 960
    },
    {
        id: "hdpi",
        label: "HDPI",
        multiplier: "1.5x",
        width: 1920,
        height: 1080
    },
    {
        id: "xhdpi",
        label: "RETINA / XHDPI",
        multiplier: "2x",
        width: 2560,
        height: 1440
    },
    {
        id: "xxhdpi",
        label: "XXHDPI",
        multiplier: "3x",
        width: 3840,
        height: 2160
    },
    {
        id: "xxxhdpi",
        label: "XXXHDPI",
        multiplier: "4x",
        width: 3840,
        height: 2880
    }
];

function getRowsModel() {
    return rowModel;
}
