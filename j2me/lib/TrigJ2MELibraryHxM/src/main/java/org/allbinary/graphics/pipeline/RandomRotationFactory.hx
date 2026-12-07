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
package org.allbinary.graphics.pipeline;

import org.allbinary.game.rand.MyRandomFactory;
import org.allbinary.math.AngleFactory;
import org.allbinary.util.BasicArrayList;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class RandomRotationFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new RandomRotationFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : RandomRotationFactory;
    private static function get_instance() : RandomRotationFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : RandomRotationFactory
    #else
    private static final instance : RandomRotationFactory = new RandomRotationFactory()
    #end
    ;
    public static function getInstance() : RandomRotationFactory {
        return RandomRotationFactory.instance;
    }

    private final myRandomFactory : MyRandomFactory = MyRandomFactory.getInstance();
    private final angleFactory : AngleFactory = AngleFactory.getInstance();
    // throws Exception
    public function getInstanceList(vector : BasicArrayList, howMuch : Int) : BasicArrayList {
        final graphicsPipe : BasicGraphicsPipeline = new BasicGraphicsPipeline(vector);
        graphicsPipe.createMatrix();
        graphicsPipe.rotateToAngle(this.angleFactory.getAt(this.getNextRandomAngle(howMuch)));
        return graphicsPipe.getMatrix();
    }

    public function getNextRandomAngle(howMuch : Int) : Int {
        return this.myRandomFactory.getNextInt(howMuch * 10);
    }

    public function new() {
    }
}

