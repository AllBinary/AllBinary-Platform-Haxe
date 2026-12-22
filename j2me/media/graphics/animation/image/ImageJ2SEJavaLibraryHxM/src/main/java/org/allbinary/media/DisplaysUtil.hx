/*
 * 
 * AllBinary Open License Version 1 
 * Copyright (c) 2022 AllBinary 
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
package org.allbinary.media;

import jre.awt.Dimension;
//import java.awt.DisplayMode;
//import java.awt.GraphicsDevice;
//import java.awt.GraphicsEnvironment;
import jre.awt.Toolkit;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class DisplaysUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new DisplaysUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public static function getInstance() : DisplaysUtil {
        return DisplaysUtil.instance;
    }

    #if cpp
    private static var jvalue_instance : DisplaysUtil;
    private static function get_instance() : DisplaysUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : DisplaysUtil
    #else
    private static final instance : DisplaysUtil = new DisplaysUtil()
    #end
    ;
    public function getPrimaryScreenSize() : Rectangle {
        final dimension : Dimension = Toolkit.getDefaultToolkit().getScreenSize();
        return new Rectangle(PointFactory.getInstance().ZERO_ZERO, dimension.width, dimension.height);
    }

    public function getScreenSizesAsRectangleArray() : haxe.ds.Vector<Rectangle> {
        final graphicsEnvironment : GraphicsEnvironment = GraphicsEnvironment.getLocalGraphicsEnvironment();
        final graphicsDeviceArray : haxe.ds.Vector<GraphicsDevice> = graphicsEnvironment.getScreenDevices();
        var graphicsDevice : GraphicsDevice = null;
        var displayMode : DisplayMode = null;
        var rectangle : Rectangle = null;
        final size : Int = graphicsDeviceArray.length;
        final rectangleArray : haxe.ds.Vector<Rectangle> = haxe.ds.Vector.fromArrayCopy([for (index in 0...size) null]);
        for (index in 0...size) {
            graphicsDevice = graphicsDeviceArray[index];
            displayMode = graphicsDevice.getDisplayMode();
            rectangle = new Rectangle(PointFactory.getInstance().ZERO_ZERO, displayMode.getWidth(), displayMode.getHeight());
            rectangleArray[index] = rectangle;
        }
        return rectangleArray;
    }

    public function new() {
    }
}

