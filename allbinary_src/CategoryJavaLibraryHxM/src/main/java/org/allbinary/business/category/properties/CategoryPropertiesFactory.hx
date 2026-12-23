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
package org.allbinary.business.category.properties;

import jre.util.HashMap;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class CategoryPropertiesFactory implements CategoryPropertiesFactoryInterface {
    public var logUtil : LogUtil = LogUtil.getInstance();
    private var categoryPropertiesInterface : CategoryPropertiesInterface;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(CategoryPropertiesFactory);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "String" : (args[0] == null || Std.isOfType(args[0], String)))) {
            final name : String = args[0];
            this._newCategoryPropertiesFactory0(name);
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Node" : (args[0] == null || Std.isOfType(args[0], Node)))) {
            final node : Node = args[0];
            this._newCategoryPropertiesFactory1(node);
        }
        else if (args.length == 1) {
            final categoryPropertiesHashMap : HashMap<Dynamic, Dynamic> = args[0];
            this._newCategoryPropertiesFactory2(categoryPropertiesHashMap);
        }
    }

    private function _newCategoryPropertiesFactory0(name : String) : Void {
        this.categoryPropertiesInterface = (cast new CategoryProperties(name) : CategoryPropertiesInterface);
    }

    private function _newCategoryPropertiesFactory1(node : Node) : Void {
        this.categoryPropertiesInterface = (cast new CategoryProperties(node) : CategoryPropertiesInterface);
    }

    private function _newCategoryPropertiesFactory2(categoryPropertiesHashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.categoryPropertiesInterface = (cast new CategoryProperties(categoryPropertiesHashMap) : CategoryPropertiesInterface);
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

