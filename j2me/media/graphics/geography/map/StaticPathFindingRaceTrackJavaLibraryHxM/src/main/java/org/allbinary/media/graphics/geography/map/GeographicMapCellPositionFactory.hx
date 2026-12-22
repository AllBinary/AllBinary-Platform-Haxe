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
package org.allbinary.media.graphics.geography.map;

import org.allbinary.string.CommonStrings;
import org.allbinary.game.layer.AllBinaryTiledLayer;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.util.ABHashtable;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GeographicMapCellPositionFactory extends GeographicMapCellPositionBaseFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_hashtable = StdUtil.getInstance().createHashtable();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    public final logUtil : LogUtil;
    #if cpp
    private static var jvalue_hashtable : ABHashtable<Any, Any>;
    private static function get_hashtable() : ABHashtable<Any, Any> { ensureJavaStaticFields(); return jvalue_hashtable; }
    private static var hashtable(get, never) : ABHashtable<Any, Any>
    #else
    private static final hashtable : ABHashtable<Any, Any> = StdUtil.getInstance().createHashtable()
    #end
    ;
    // throws Exception
    public override function getInstanceFor(geographicMapInterface : BasicGeographicMap) : BasicGeographicMapCellPositionFactory {
        final commonStrings : CommonStrings = CommonStrings.getInstance();
        final allBinaryTiledLayer : AllBinaryTiledLayer = geographicMapInterface.getAllBinaryTiledLayer();
        var geographicMapCellPositionFactoryCanBeNull : Any = GeographicMapCellPositionFactory.hashtable.get(allBinaryTiledLayer.getDataId());
        if (geographicMapCellPositionFactoryCanBeNull == null) {
            this.logUtil.putF(Std.string(new StringMaker().append("Creating GeographicMapCellPositionFactory for TileLayer: ").appendint(jre.lang.JavaNumber.toInt(jre.lang.JavaObject.intValue(allBinaryTiledLayer.getDataId())))), this, commonStrings.GET_INSTANCE);
            geographicMapCellPositionFactoryCanBeNull = new BasicGeographicMapCellPositionFactory(geographicMapInterface);
            GeographicMapCellPositionFactory.hashtable.put(allBinaryTiledLayer.getDataId(), geographicMapCellPositionFactoryCanBeNull);
            return (cast geographicMapCellPositionFactoryCanBeNull : BasicGeographicMapCellPositionFactory);
        } else {
            this.logUtil.putF(Std.string(new StringMaker().append("Reusing GeographicMapCellPositionFactory for TileLayer: ").appendint(jre.lang.JavaNumber.toInt(jre.lang.JavaObject.intValue(allBinaryTiledLayer.getDataId())))), this, commonStrings.GET_INSTANCE);
            return (cast geographicMapCellPositionFactoryCanBeNull : BasicGeographicMapCellPositionFactory);
        }
    }

    public static function getHashtable() : ABHashtable<Any, Any> {
        return GeographicMapCellPositionFactory.hashtable;
    }

    public function new() {
        super();
        this.logUtil = LogUtil.getInstance();
    }
}

