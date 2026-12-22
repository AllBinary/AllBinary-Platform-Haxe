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
package org.allbinary.game.layer;

import org.allbinary.ai.ArtificialIntelligence;
import org.allbinary.ai.ArtificialIntelligenceInterface;
import org.allbinary.game.collision.CollidableBaseBehavior;
import org.allbinary.game.collision.CollidableBaseBehaviorFactory;
import org.allbinary.game.collision.CollidableInterfaceCompositeInterface;
import org.allbinary.game.collision.CollidableNeverCollideBehaviorFactory;
import org.allbinary.graphics.Rectangle;
import org.allbinary.graphics.RectangleFactory;
import org.allbinary.logic.communication.log.ForcedLogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonSeps;
import org.allbinary.view.ViewPositionBase;
import org.allbinary.logic.NullUtil;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class CollidableCompositeLayer extends AllBinaryGameLayer implements CollidableInterfaceCompositeInterface {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_NULL_COLLIDABLE_COMPOSITE_LAYER = NullUtil.getInstance().NULL_OBJECT;
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_NULL_COLLIDABLE_COMPOSITE_LAYER : Any;
    private static function get_NULL_COLLIDABLE_COMPOSITE_LAYER() : Any { ensureJavaStaticFields(); return jvalue_NULL_COLLIDABLE_COMPOSITE_LAYER; }
    private static function set_NULL_COLLIDABLE_COMPOSITE_LAYER(v : Any) : Any { ensureJavaStaticFields(); return jvalue_NULL_COLLIDABLE_COMPOSITE_LAYER = v; }
    private static var NULL_COLLIDABLE_COMPOSITE_LAYER(get, set) : Any
    #else
    private static var NULL_COLLIDABLE_COMPOSITE_LAYER : Any = NullUtil.getInstance().NULL_OBJECT
    #end
    ;
    public static function getNullInstance() : CollidableCompositeLayer {
        if (CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER == NullUtil.getInstance().NULL_OBJECT) {
            CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER = new CollidableCompositeLayer(StringUtil.getInstance().EMPTY_STRING, RectangleFactory.SINGLETON, ViewPositionBase.NULL_VIEW_POSITION, CollidableNeverCollideBehaviorFactory.getInstance());
        }
        return (cast CollidableCompositeLayer.NULL_COLLIDABLE_COMPOSITE_LAYER : CollidableCompositeLayer);
    }

    private var collidableInferface : CollidableBaseBehavior;
    public function new(name : String, layerInfo : Rectangle, viewPosition : ViewPositionBase, collidableBaseBehaviorFactory : CollidableBaseBehaviorFactory) {
        super(name, layerInfo, viewPosition);
        this.collidableInferface = CollidableNeverCollideBehaviorFactory.getInstance().createBehavior();
        if (collidableBaseBehaviorFactory != CollidableNeverCollideBehaviorFactory.getInstance()) {
            this.setCollidableInferface(collidableBaseBehaviorFactory.createBehavior());
        }
    }

    public function getArtificialIntelligenceInterface() : ArtificialIntelligenceInterface {
        ForcedLogUtil.log(this.commonStrings.NOT_IMPLEMENTED, this);
        return ArtificialIntelligence.getInstance();
    }

    public function getCollidableInferface() : CollidableBaseBehavior {
        return this.collidableInferface;
    }

    public function setCollidableInferface(collidableInferface : CollidableBaseBehavior) : Void {
        this.collidableInferface = collidableInferface;
    }

    public override function implmentsCollidableInterface() : Bool {
        return true;
    }

    public override function toStringAppend(stringBuffer : StringMaker) : Void {
        final commonSeps : CommonSeps = CommonSeps.getInstance();
        super.toStringAppend(stringBuffer);
        stringBuffer.append(commonSeps.NEW_LINE);
        stringBuffer.append(Std.string(this.getCollidableInferface()));
    }

    public override function toString() : String {
        final stringBuffer : StringMaker = new StringMaker();
        this.toStringAppend(stringBuffer);
        return Std.string(stringBuffer);
    }

}

