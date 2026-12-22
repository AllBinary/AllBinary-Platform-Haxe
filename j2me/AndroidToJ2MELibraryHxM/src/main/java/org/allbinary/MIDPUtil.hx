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
package org.allbinary;

import jre.io.IOException;
import jre.io.InputStream;
import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.Item;
import javax.microedition.media.Manager;
import javax.microedition.media.MediaException;
import javax.microedition.media.Player;
import org.allbinary.graphics.displayable.screen.CommandForm;

//like microemu-playn, so the languages without overloading can be generated. The J2ME version uses the MIDP overloads.
#if cpp
@:cppFileCode('#include <mutex>')
#end
class MIDPUtil {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new MIDPUtil();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : MIDPUtil;
    private static function get_instance() : MIDPUtil { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : MIDPUtil
    #else
    private static final instance : MIDPUtil = new MIDPUtil()
    #end
    ;
    public static function getInstance() : MIDPUtil {
        return MIDPUtil.instance;
    }

    public function createImageWH(width : Int, height : Int) : Image {
        return Image.createImageWH(width, height);
    }

    public function createImageFromByteArray(imageData : haxe.ds.Vector<Int>, imageOffset : Int, imageLength : Int) : Image {
        return Image.createImageFromByteArray(imageData, imageOffset, imageLength);
    }

    // throws IOException
    public function createImageFromInputStream(inputStream : InputStream) : Image {
        return Image.createImageFromInputStream(inputStream);
    }

    // throws IOException, MediaException
    public function createPlayerFromInputStream(inputStream : InputStream, type : String) : Player {
        return Manager.createPlayerFromInputStream(inputStream, type);
    }

    public function appendItem(form : CommandForm, item : Item) : Int {
        return form.appendItem(item);
    }

    public function new() {
    }
}

