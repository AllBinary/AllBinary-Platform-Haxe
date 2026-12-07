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
package org.allbinary.game.layer.pickup;

import javax.microedition.lcdui.Graphics;
import org.allbinary.animation.Animation;
import org.allbinary.animation.NullAnimationFactory;
import org.allbinary.graphics.PointFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.layer.AllBinaryLayer;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.view.ViewPosition;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class IconLayer extends AllBinaryLayer {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_ICON_LAYER = new IconLayer(NullAnimationFactory.getFactoryInstance().getInstanceFor(0), 0, 0);
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_ICON_LAYER : IconLayer;
    private static function get_NULL_ICON_LAYER() : IconLayer { ensureJavaStaticFields(); return jvalue_NULL_ICON_LAYER; }
    public static var NULL_ICON_LAYER(get, never) : IconLayer
    #else
    public static final NULL_ICON_LAYER : IconLayer = new IconLayer(NullAnimationFactory.getFactoryInstance().getInstanceFor(0), 0, 0)
    #end
    ;
    private var animationInterface : Animation;
    public function new(animationInterface : Animation, width : Int, height : Int) {
        super(StringUtil.getInstance().EMPTY_STRING, new Rectangle(PointFactory.getInstance().ZERO_ZERO, width, height), ViewPosition.getInstanceD());
        this.animationInterface = animationInterface;
    }

    public override function paint(graphics : Graphics) : Void {
        this.animationInterface.paintXY(graphics, this.x, this.y);
    }

    public override function paintThreed(graphics : Graphics) : Void {
        this.animationInterface.paintThreedXYZ(graphics, this.x, this.y, this.z);
    }

    public function getAnimationInterface() : Animation {
        return this.animationInterface;
    }

}

