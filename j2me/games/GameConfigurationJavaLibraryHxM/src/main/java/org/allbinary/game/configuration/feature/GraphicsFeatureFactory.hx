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
package org.allbinary.game.configuration.feature;

import org.allbinary.logic.string.StringUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GraphicsFeatureFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GraphicsFeatureFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GraphicsFeatureFactory;
    private static function get_instance() : GraphicsFeatureFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GraphicsFeatureFactory
    #else
    private static final instance : GraphicsFeatureFactory = new GraphicsFeatureFactory()
    #end
    ;
    public static function getInstance() : GraphicsFeatureFactory {
        return GraphicsFeatureFactory.instance;
    }

    public function new() {
    }

    public final NONE : GraphicsFeature = new GraphicsFeature(StringUtil.getInstance().NULL_STRING);
    public final TRANSPARENT_IMAGE_CREATION : GraphicsFeature = new GraphicsFeature("Transparent Image Creation");
    public final IMAGE_GRAPHICS : GraphicsFeature = new GraphicsFeature("Image Graphics");
    public final IMAGE_ROTATION_ON_THE_FLY : GraphicsFeature = new GraphicsFeature("Image Rotated On The Fly");
    public final IMAGE_TO_ARRAY_GRAPHICS : GraphicsFeature = new GraphicsFeature("Image To Array Graphics");
    public final SPRITE_QUARTER_ROTATION_GRAPHICS : GraphicsFeature = new GraphicsFeature("Sprite Quarter Rotation Graphics");
    public final SPRITE_FULL_GRAPHICS : GraphicsFeature = new GraphicsFeature("Sprite Full Rotation Graphics");
    public final VECTOR_GRAPHICS : GraphicsFeature = new GraphicsFeature("BasicArrayList Graphics");
    public final VECTOR_TO_IMAGE_GRAPHICS : GraphicsFeature = new GraphicsFeature("BasicArrayList To Image Graphics");
}

