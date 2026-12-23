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
package org.allbinary.business.category.properties.root.store.theme;

import jre.util.HashMap;
import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface;
import org.allbinary.business.category.properties.CategoryPropertiesInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.visual.transform.info.TransformInfoInterface;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class RootStoreThemeCategoryPropertiesFactory implements CategoryPropertiesFactoryInterface {
    public var logUtil : LogUtil = LogUtil.getInstance();
    private var categoryPropertiesInterface : CategoryPropertiesInterface;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(RootStoreThemeCategoryPropertiesFactory);
        if (args.length == 1) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            this._newRootStoreThemeCategoryPropertiesFactory0(transformInfoInterface);
        }
        else if (args.length == 2 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "TransformInfoInterface" : (args[0] == null || Std.isOfType(args[0], TransformInfoInterface))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "AbPath" : (args[1] == null || Std.isOfType(args[1], AbPath)))) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final abPath : AbPath = args[1];
            this._newRootStoreThemeCategoryPropertiesFactory1(transformInfoInterface, abPath);
        }
        else if (args.length == 2 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "TransformInfoInterface" : (args[0] == null || Std.isOfType(args[0], TransformInfoInterface))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "Node" : (args[1] == null || Std.isOfType(args[1], Node)))) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final node : Node = args[1];
            this._newRootStoreThemeCategoryPropertiesFactory2(transformInfoInterface, node);
        }
        else if (args.length == 2) {
            final transformInfoInterface : TransformInfoInterface = args[0];
            final categoryPropertiesHashMap : HashMap<Dynamic, Dynamic> = args[1];
            this._newRootStoreThemeCategoryPropertiesFactory3(transformInfoInterface, categoryPropertiesHashMap);
        }
    }

    private function _newRootStoreThemeCategoryPropertiesFactory0(transformInfoInterface : TransformInfoInterface) : Void {
        this.categoryPropertiesInterface = (cast new RootStoreThemeCategoryProperties(transformInfoInterface) : CategoryPropertiesInterface);
    }

    private function _newRootStoreThemeCategoryPropertiesFactory1(transformInfoInterface : TransformInfoInterface, abPath : AbPath) : Void {
        this.categoryPropertiesInterface = (cast new RootStoreThemeCategoryProperties(transformInfoInterface, abPath) : CategoryPropertiesInterface);
    }

    private function _newRootStoreThemeCategoryPropertiesFactory2(transformInfoInterface : TransformInfoInterface, node : Node) : Void {
        this.categoryPropertiesInterface = (cast new RootStoreThemeCategoryProperties(transformInfoInterface, node) : CategoryPropertiesInterface);
    }

    private function _newRootStoreThemeCategoryPropertiesFactory3(transformInfoInterface : TransformInfoInterface, categoryPropertiesHashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.categoryPropertiesInterface = (cast new RootStoreThemeCategoryProperties(transformInfoInterface, categoryPropertiesHashMap) : CategoryPropertiesInterface);
    }

    public function getInstanceFor() : CategoryPropertiesInterface {
        try {
            return (cast this.categoryPropertiesInterface : CategoryPropertiesInterface);
        } catch (e : haxe.Exception) {
            final commonStrings : CommonStrings = CommonStrings.getInstance();
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, commonStrings.GET_INSTANCE, e);
            }
            return null;
        }
    }

}

