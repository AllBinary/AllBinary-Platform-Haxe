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
package org.allbinary.graphics.j2me.workarea.tools;

import jre.util.HashMap;
import org.allbinary.log.LOGGING;
import org.allbinary.logic.StdUtil;
import org.allbinary.util.BasicArrayList;
import org.w3c.dom.Node;

#if cpp
@:cppFileCode('#include <mutex>')
#end
class GraphicItemFactory {
    #if cpp
    private static var jstaticStarted : Bool;
    private static var jstaticFailure : Dynamic;
    private static function ensureJavaStaticFields() : Void {
        untyped __cpp__('static std::recursive_mutex gate; std::lock_guard<std::recursive_mutex> guard(gate)');
        if (jstaticFailure != null) throw jstaticFailure;
        if (jstaticStarted) return;
        jstaticStarted = true;
        try {
            jvalue_instance = new GraphicItemFactory();
        } catch (error : Dynamic) {
            jstaticFailure = error;
            throw error;
        }
    }
    #end

    #if cpp
    private static var jvalue_instance : GraphicItemFactory;
    private static function get_instance() : GraphicItemFactory { ensureJavaStaticFields(); return jvalue_instance; }
    private static var instance(get, never) : GraphicItemFactory
    #else
    private static final instance : GraphicItemFactory = new GraphicItemFactory()
    #end
    ;
    public static function getInstance() : GraphicItemFactory {
        return GraphicItemFactory.instance;
    }

    private final graphicItems : HashMap<Dynamic, Dynamic>;
    private final DEFAULT : GraphicsItemInterfaceFactoryInterface = new SelectionToolFactory();
    public function new() {
        this.graphicItems = StdUtil.getInstance().createHashMap();
        this.graphicItems.put(LinesGraphicItem.getStaticName(), new LinesGraphicItemFactory());
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], String))) {
            return this.getInstanceFor_String(args[0]);
        }
        if (args.length == 1) {
            return this.getInstanceFor_BasicArrayList(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    public function getInstanceFor_String(itemName : String) : GraphicsItemInterfaceFactoryInterface {
        var graphicsItemInterfaceFactoryInterface : GraphicsItemInterfaceFactoryInterface = (cast this.graphicItems.get(itemName) : GraphicsItemInterfaceFactoryInterface);
        if (graphicsItemInterfaceFactoryInterface == null) {
            graphicsItemInterfaceFactoryInterface = DEFAULT;
        }
        return graphicsItemInterfaceFactoryInterface;
    }

    // throws Exception
    public function getInstanceFor_BasicArrayList(graphicItemNodeList : BasicArrayList) : HashMap<Dynamic, Dynamic> {
        var numberOfItems : Int = graphicItemNodeList.size();
        var graphicItemHashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        if (LOGGING.contains(LOGGING.MENUEVENT)) {
        }
        for (index in 0...numberOfItems) {
            var graphicItem : GraphicItemInterface = GraphicItemBuilder.getInstance((cast graphicItemNodeList.get(index) : Node));
            graphicItemHashMap.put(graphicItem.getTreeNode(), graphicItem);
        }
        return graphicItemHashMap;
    }

}

