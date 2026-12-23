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
import org.allbinary.business.category.CategoryData;
import org.allbinary.business.category.CategoryInterface;
import org.allbinary.business.category.CategoryUtil;
import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.communication.sql.AbSqlData;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.io.path.AbPathData;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.logic.string.StringValidationUtil;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class CategoryProperties implements CategoryPropertiesInterface {
    public var logUtil : LogUtil = LogUtil.getInstance();
    private static final MAXDEPTH : Int = 100;
    private var category : String;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(CategoryProperties);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "String" : (args[0] == null || Std.isOfType(args[0], String)))) {
            final name : String = args[0];
            this._newCategoryProperties0(name);
        }
        else if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Node" : (args[0] == null || Std.isOfType(args[0], Node)))) {
            final node : Node = args[0];
            this._newCategoryProperties1(node);
        }
        else if (args.length == 1) {
            final categoryPropertiesHashMap : HashMap<Dynamic, Dynamic> = args[0];
            this._newCategoryProperties2(categoryPropertiesHashMap);
        }
    }

    private function _newCategoryProperties0(name : String) : Void {
        this.category = name;
    }

    private function _newCategoryProperties1(node : Node) : Void {
        this.category = CategoryUtil.getNameFromNode(node);
    }

    private function _newCategoryProperties2(categoryPropertiesHashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.category = (cast categoryPropertiesHashMap.get(CategoryData.getInstance().NAME) : String);
    }

    public function isRealRoot() : Bool {
        return false;
    }

    public function isRoot() : Bool {
        return false;
    }

    public function getKey() : Any {
        return (cast this.getValue() : Any);
    }

    public function getValue() : String {
        return this.category;
    }

    // throws Exception
    public function getPath(categoryHierarchyInterface : CategoryHierarchyInterface) : AbPath {
        final abPathData : AbPathData = AbPathData.getInstance();
        final pathStringBuffer : StringMaker = new StringMaker();
        final list : BasicArrayList = new BasicArrayListD();
        var nextParentCategoryInterface : CategoryInterface = categoryHierarchyInterface.getParent();
        if (this != nextParentCategoryInterface.getProperties()) {
            var depthIndex : Int = 0;
            while (nextParentCategoryInterface != null) {
                if (nextParentCategoryInterface.getProperties().isRealRoot()) {
                    break;
                }
                if (nextParentCategoryInterface.getProperties().isRoot()) {
                    list.addAt(0, Std.string(nextParentCategoryInterface.getPath()));
                } else {
                    pathStringBuffer.delete(0, pathStringBuffer.length());
                    list.addAt(0, Std.string(pathStringBuffer.append(abPathData.SEPARATOR).append(nextParentCategoryInterface.getProperties().getValue())));
                }
                if (nextParentCategoryInterface == nextParentCategoryInterface.getHierarchy().getParent()) {
                    break;
                }
                nextParentCategoryInterface = nextParentCategoryInterface.getHierarchy().getParent();
                depthIndex++;
                if (depthIndex > CategoryProperties.MAXDEPTH) {
                    throw new jre.lang.JavaException("Probably Major Error");
                }
            }
        }
        pathStringBuffer.delete(0, pathStringBuffer.length());
        pathStringBuffer.append(abPathData.SEPARATOR).append(this.getValue());
        final size : Int = list.size();
        for (index in 0...size) {
            pathStringBuffer.append((cast list.get(index) : String));
        }
        pathStringBuffer.append(abPathData.SEPARATOR);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
            this.logUtil.putF("path = " + Std.string(pathStringBuffer), this, "getPath");
        }
        return new AbPath(Std.string(pathStringBuffer), StringUtil.getInstance().EMPTY_STRING);
    }

    public function getFileName() : String {
        return this.getValue() + AbPathData.getInstance().EXTENSION_SEP + CategoryData.getInstance().UNCRYPTED_EXTENSION;
    }

    // throws Exception
    public function getWebAppPath() : AbPath {
        throw new jre.lang.JavaException("Not Root");
    }

    public function setValue(value : String) : Void {
        this.category = value;
    }

    public function isValid(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.isValid_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isValid");
    }

    public function isValid_() : Null<Bool> {
        var returnBoolean : Null<Bool> = false;
        if (StringValidationUtil.getInstance().isValidRequired(this.category, 1, AbSqlData.MAXSTRING)) {
            returnBoolean = true;
        }
        return returnBoolean;
    }

    public function toHashMap(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toHashMap_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toHashMap");
    }

    public function toHashMap_() : HashMap<Dynamic, Dynamic> {
        var categoryHashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        categoryHashMap.put(CategoryData.getInstance().NAME, this.category);
        return categoryHashMap;
    }

    public function toVector(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toVector_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toVector");
    }

    public function toVector_() : BasicArrayList {
        var categoryVector : BasicArrayList = new BasicArrayListD();
        categoryVector.add(this.category);
        return categoryVector;
    }

    // throws Exception
    public function toValidationInfoDoc() : Document {
        return null;
    }

    // throws Exception
    public function toValidationInfoNode(document : Document) : Node {
        return null;
    }

    public function validationInfo(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.validationInfo_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: validationInfo");
    }

    // throws Exception
    public function validationInfo_() : String {
        return null;
    }

}

