/*
 *
 * AllBinary Open License Version 1
 * Copyright (c) 2011 AllBinary
 * 
 * By agreeing to this license you and any business entity you represent are
 * legally bound to the AllBinary Open License Version 1 legal agreement.
 * 
 * You may obtain the AllBinary Open License Version 1 legal agreement from
 * AllBinary or the root directory of AllBinary's AllBinary Platform repository.
 * 
 * Created By: Travis Berthelot
 *  
 */
// Generated Code Do Not Modify
package org.allbinary.media.image;

//import java.awt.GraphicsEnvironment;
//import java.awt.GraphicsDevice;
//import java.awt.GraphicsConfiguration;
//import java.awt.Graphics2D;
//import java.awt.image.BufferedImage;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonLabels;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class ImageUnifierUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new ImageUnifierUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : ImageUnifierUtil;
    private static function get_instance() : ImageUnifierUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : ImageUnifierUtil
    #else
    private static final instance : ImageUnifierUtil = new ImageUnifierUtil()
    #end
    ;
    public static function getInstance() : ImageUnifierUtil {
        return ImageUnifierUtil.instance;
    }

    private final imageUtil : ImageUtil = ImageUtil.getInstance();
    public function new() {
    }

    public function getDefaultConfiguration() : GraphicsConfiguration {
        var ge : GraphicsEnvironment = GraphicsEnvironment.getLocalGraphicsEnvironment();
        var gd : GraphicsDevice = ge.getDefaultScreenDevice();
        return gd.getDefaultConfiguration();
    }

    public function getImage(bufferedImageArray : haxe.ds.Vector<BufferedImage>, imageUnifierProperties : ImageUnifierProperties) : BufferedImage {
        var newBufferedImage : BufferedImage = this.imageUtil.create(imageUnifierProperties.getWidth(), imageUnifierProperties.getHeight());
        final commonLabels : CommonLabels = CommonLabels.getInstance();
        this.logUtil.putF("Setting Image - " + jre.lang.JavaField.text(commonLabels.WIDTH_LABEL) + newBufferedImage.getWidth() + jre.lang.JavaField.text(commonLabels.HEIGHT_LABEL) + newBufferedImage.getHeight(), this, "getImage");
        var g : Graphics2D = newBufferedImage.createGraphics();
        var columnIndex : Int = 0;
        var rowIndex : Int = 0;
        for (index in 0...bufferedImageArray.length) {
            var x : Int = jre.lang.JavaObject.intValue(imageUnifierProperties.getImageUnifierCell().getWidth()) * columnIndex++;
            var y : Int = jre.lang.JavaObject.intValue(imageUnifierProperties.getImageUnifierCell().getHeight()) * rowIndex;
            this.logUtil.putF("Adding Image: " + index + " x: " + x + " y: " + y, this, "getImage");
            g.drawImage(bufferedImageArray[index], x, y, jre.lang.JavaObject.intValue(imageUnifierProperties.getImageUnifierCell().getWidth()), jre.lang.JavaObject.intValue(imageUnifierProperties.getImageUnifierCell().getHeight()), null);
            var totalColumnsMinusOne : Int = (jre.lang.JavaObject.intValue(imageUnifierProperties.getColumns()) - 1);
            if (columnIndex > totalColumnsMinusOne) {
                rowIndex++;
                columnIndex = 0;
            }
        }
        g.dispose();
        return newBufferedImage;
    }

}

