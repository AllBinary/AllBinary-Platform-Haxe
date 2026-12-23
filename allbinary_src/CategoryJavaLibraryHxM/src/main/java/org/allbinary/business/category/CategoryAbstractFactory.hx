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
package org.allbinary.business.category;

import jre.util.HashMap;
import org.allbinary.business.category.properties.CategoryPropertiesFactory;
import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class CategoryAbstractFactory implements CategoryFactoryInterface {
    public final logUtil : LogUtil = LogUtil.getInstance();
    public final commonStrings : CommonStrings = CommonStrings.getInstance();
    public function new() {
    }

    public function getRootInstance(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.getRootInstance_();
        }
        if (args.length == 1) {
            return this.getRootInstance_AbPath(args[0]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getRootInstance");
    }

    public function getRootInstance_() : CategoryInterface {
        throw new jre.lang.JavaException();
    }

    public function getRootInstance_AbPath(categoryAbPath : AbPath) : CategoryInterface {
        throw new jre.lang.JavaException();
    }

    public function getRootInstanceFromNode(node : Node) : CategoryInterface {
        throw new jre.lang.JavaException();
    }

    public function getInstanceFor(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], String))) {
            return this.getInstanceFor_String(args[0]);
        }
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], CategoryInterface)) && (args[1] == null || Std.isOfType(args[1], CategoryInterface)) && (args[2] == null || Std.isOfType(args[2], String))) {
            return this.getInstanceFor_CategoryInterface_CategoryInterface_String(args[0], args[1], args[2]);
        }
        if (args.length == 1) {
            return this.getInstanceFor_Node(args[0]);
        }
        if (args.length == 3 && (args[0] == null || Std.isOfType(args[0], CategoryInterface)) && (args[1] == null || Std.isOfType(args[1], CategoryInterface)) && (args[2] == null || Std.isOfType(args[2], Node))) {
            return this.getInstanceFor_CategoryInterface_CategoryInterface_Node(args[0], args[1], args[2]);
        }
        if (args.length == 3) {
            return this.getInstanceFor_CategoryInterface_CategoryInterface_HashMap(args[0], args[1], args[2]);
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: getInstance");
    }

    public function getInstanceFor_String(categoryName : String) : CategoryInterface {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(String)");
            }
            var categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface = (cast new CategoryPropertiesFactory(categoryName) : CategoryPropertiesFactoryInterface);
            return (cast new Category(categoryPropertiesFactoryInterface) : CategoryInterface);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(String, int)", e);
            }
            return null;
        }
    }

    public function getInstanceFor_CategoryInterface_CategoryInterface_String(rootCategoryInterface : CategoryInterface, parentCategoryInterface : CategoryInterface, categoryName : String) : CategoryInterface {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(CategoryInterface, CategoryInterface, String)");
            }
            var categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface = (cast new CategoryPropertiesFactory(categoryName) : CategoryPropertiesFactoryInterface);
            return (cast new Category(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) : CategoryInterface);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface , String, int)", e);
            }
            return null;
        }
    }

    public function getInstanceFor_Node(node : Node) : CategoryInterface {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(Node)");
            }
            var categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface = (cast new CategoryPropertiesFactory(node) : CategoryPropertiesFactoryInterface);
            return (cast new Category(categoryPropertiesFactoryInterface) : CategoryInterface);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)) {
                this.logUtil.put(this.commonStrings.EXCEPTION, this, "getInstance(Node, int)", e);
            }
            return null;
        }
    }

    public function getInstanceFor_CategoryInterface_CategoryInterface_Node(rootCategoryInterface : CategoryInterface, parentCategoryInterface : CategoryInterface, node : Node) : CategoryInterface {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(CategoryInterface, CategoryInterface, Node)");
            }
            var categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface = (cast new CategoryPropertiesFactory(node) : CategoryPropertiesFactoryInterface);
            return (cast new Category(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) : CategoryInterface);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().ENTITYFACTORYERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, Node, int)", e);
            }
            return null;
        }
    }

    public function getInstanceFor_CategoryInterface_CategoryInterface_HashMap(rootCategoryInterface : CategoryInterface, parentCategoryInterface : CategoryInterface, categoryPropertiesHashMap : HashMap<Dynamic, Dynamic>) : CategoryInterface {
        try {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
                this.logUtil.putF(this.commonStrings.START, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)");
            }
            var categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface = (cast new CategoryPropertiesFactory(categoryPropertiesHashMap) : CategoryPropertiesFactoryInterface);
            return (cast new Category(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface) : CategoryInterface);
        } catch (e : haxe.Exception) {
            if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORYERROR)) {
                this.logUtil.put(commonStrings.EXCEPTION, this, "getInstance(CategoryInterface, CategoryInterface, HashMap)", e);
            }
            return null;
        }
    }

}

