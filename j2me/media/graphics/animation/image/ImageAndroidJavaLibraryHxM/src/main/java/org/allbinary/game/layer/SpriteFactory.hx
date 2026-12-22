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
package org.allbinary.game.layer;

import javax.microedition.lcdui.Image;
import javax.microedition.lcdui.game.Sprite;
import org.allbinary.string.CommonSeps;
import org.allbinary.string.CommonStrings;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.communication.log.LogUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class SpriteFactory implements SpriteFactoryInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new SpriteFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil = LogUtil.getInstance();
    #if cpp
    private static var jvalue_instance : SpriteFactory;
    private static function get_instance() : SpriteFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : SpriteFactory
    #else
    private static final instance : SpriteFactory = new SpriteFactory()
    #end
    ;
    public static function getInstance() : SpriteFactory {
        return SpriteFactory.instance;
    }

    public function createSprite(image : Image, frameWidth : Int, frameHeight : Int) : Sprite {
        return new Sprite(image, frameWidth, frameHeight, jre.lang.JavaNumber.divide(image.getWidth(), frameWidth), jre.lang.JavaNumber.divide(image.getHeight(), frameHeight));
    }

    public function new() {
    }
}

