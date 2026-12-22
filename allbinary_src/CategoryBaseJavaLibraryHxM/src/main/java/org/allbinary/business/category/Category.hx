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
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.category.hierarchy.CategoryHierarchy;
import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface;
import org.allbinary.business.category.properties.CategoryPropertiesFactoryInterface;
import org.allbinary.business.category.properties.CategoryPropertiesInterface;
import org.allbinary.business.category.properties.root.RootCategoryPropertiesInterface;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.string.StringMaker;
import org.allbinary.logic.string.StringUtil;
import org.allbinary.string.CommonStrings;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory;
import org.allbinary.logic.communication.log.config.type.LogConfigTypes;

class Category implements CategoryInterface {
    public var logUtil : LogUtil = LogUtil.getInstance();
    public var commonStrings : CommonStrings = CommonStrings.getInstance();
    private var categoryHierarchyInterface : CategoryHierarchyInterface;
    private var categoryPropertiesInterface : CategoryPropertiesInterface;
    private var childCategoryVector : BasicArrayList = new BasicArrayListD();
    private var typeVector : BasicArrayList = new BasicArrayListD();
    private var PROPERTIES : Null<Int> = 1;
    private var CATEGORY : Null<Int> = 0;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(Category);
        if (args.length == 1) {
            final categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface = args[0];
            this._newCategory0(categoryPropertiesFactoryInterface);
        }
        else if (args.length == 2) {
            final categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface = args[0];
            final level : Int = args[1];
            this._newCategory1(categoryPropertiesFactoryInterface, level);
        }
        else if (args.length == 3) {
            final rootCategoryInterface : CategoryInterface = args[0];
            final parentCategoryInterface : CategoryInterface = args[1];
            final categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface = args[2];
            this._newCategory2(rootCategoryInterface, parentCategoryInterface, categoryPropertiesFactoryInterface);
        }
    }

    private function _newCategory0(categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface) : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
            this.logUtil.putF(this.commonStrings.CONSTRUCTOR, this, "Category(CategoryPropertiesFactoryInterface)");
        }
        this.categoryPropertiesInterface = categoryPropertiesFactoryInterface.getInstanceFor();
        this.categoryHierarchyInterface = (cast new CategoryHierarchy(this, this) : CategoryHierarchyInterface);
        this.log();
    }

    private function _newCategory1(categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface, level : Int) : Void {
        this.categoryPropertiesInterface = categoryPropertiesFactoryInterface.getInstanceFor();
        this.categoryHierarchyInterface = (cast new CategoryHierarchy(this, this, level) : CategoryHierarchyInterface);
        this.log();
    }

    private function _newCategory2(rootCategoryInterface : CategoryInterface, parentCategoryInterface : CategoryInterface, categoryPropertiesFactoryInterface : CategoryPropertiesFactoryInterface) : Void {
        this.categoryPropertiesInterface = (cast categoryPropertiesFactoryInterface.getInstanceFor() : CategoryPropertiesInterface);
        this.categoryHierarchyInterface = (cast new CategoryHierarchy(rootCategoryInterface, parentCategoryInterface) : CategoryHierarchyInterface);
        this.log();
    }

    // throws Exception
    public function getKey() : Any {
        return this.categoryPropertiesInterface.getKey();
    }

    private static final NOT_ROOT : String = "This is not the root so it has no file path.";
    // throws Exception
    public function getRootFilePath() : AbPath {
        var rootAbPath : AbPath = new AbPath(NOT_ROOT, StringUtil.getInstance().EMPTY_STRING);
        var categoryInterface : CategoryInterface = this.categoryHierarchyInterface.getRoot();
        if (categoryInterface.getProperties().isRoot()) {
            var rootCategoryPropertiesInterface : RootCategoryPropertiesInterface = (cast categoryInterface.getProperties() : RootCategoryPropertiesInterface);
            rootAbPath = rootCategoryPropertiesInterface.getRootFilePath();
        }
        return rootAbPath;
    }

    // throws Exception
    public function getFilePath() : AbPath {
        return new AbPath(Std.string(this.getRootFilePath()) + Std.string(this.getProperties().getPath(this.getHierarchy())), this.getProperties().getFileName());
    }

    // throws Exception
    public function getWebAppPath() : AbPath {
        var categoryInterface : CategoryInterface = this.categoryHierarchyInterface.getRoot();
        return categoryInterface.getProperties().getWebAppPath();
    }

    // throws Exception
    public function getPath() : AbPath {
        return this.categoryPropertiesInterface.getPath(this.categoryHierarchyInterface);
    }

    // synchronized
    public function addChildProperty(categoryPropertiesInterface : CategoryPropertiesInterface) : Bool {
        this.typeVector.add(this.PROPERTIES);
        return this.childCategoryVector.add(categoryPropertiesInterface);
    }

    // synchronized
    public function addChild(categoryInterface : CategoryInterface) : Bool {
        this.removeDuplicateChild(categoryInterface);
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
            this.logUtil.putF("adding", this, "addChild");
        }
        var childCategoryHierarchyInterface : CategoryHierarchyInterface = categoryInterface.getHierarchy();
        childCategoryHierarchyInterface.setParent(this);
        childCategoryHierarchyInterface.setRoot(this.getHierarchy().getRoot());
        categoryInterface.setHierarchy(childCategoryHierarchyInterface);
        this.typeVector.add(this.CATEGORY);
        return this.childCategoryVector.add(categoryInterface);
    }

    public function getChildNodes() : BasicArrayList {
        return this.childCategoryVector;
    }

    // synchronized
    public function removeChild(categoryInterface : CategoryInterface) : Bool {
        final removalVector : BasicArrayList = new BasicArrayListD();
        var bool_return : Bool = false;
        final size : Int = this.childCategoryVector.size();
        for (index in 0...size) {
            if (this.CATEGORY == this.typeVector.get(index)) {
                var anyType : Any = this.childCategoryVector.get(index);
                var currentCategoryInterface : CategoryInterface = (cast anyType : CategoryInterface);
                if (jre.lang.JavaObject.compareTo(currentCategoryInterface.getProperties().getValue(), categoryInterface.getProperties().getValue()) == 0) {
                    removalVector.add(currentCategoryInterface);
                    bool_return = true;
                }
            }
        }
        this.removal(removalVector);
        return bool_return;
    }

    private function removal(removalVector : BasicArrayList) : Void {
        final removalSize : Int = removalVector.size();
        for (index in 0...removalSize) {
            var anyType : Any = removalVector.get(index);
            var objectIndex : Int = this.childCategoryVector.indexOf(anyType);
            this.typeVector.remove(objectIndex);
            this.childCategoryVector.remove(objectIndex);
        }
    }

    // synchronized
    private function removeDuplicateChild(categoryInterface : CategoryInterface) : Bool {
        final removalVector : BasicArrayList = new BasicArrayListD();
        var bool_return : Bool = false;
        final size : Int = this.childCategoryVector.size();
        for (index in 0...size) {
            var anyType : Any = this.childCategoryVector.get(index);
            if (this.PROPERTIES == this.typeVector.get(index)) {
                var categoryPropertiesInterface : CategoryPropertiesInterface = (cast anyType : CategoryPropertiesInterface);
                if (jre.lang.JavaObject.compareTo(categoryInterface.getProperties().getValue(), categoryPropertiesInterface.getValue()) == 0) {
                    removalVector.add(categoryPropertiesInterface);
                    bool_return = true;
                    break;
                }
            } else if (this.CATEGORY == this.typeVector.get(index)) {
                var existingCategoryInterface : CategoryInterface = (cast anyType : CategoryInterface);
                var categoryPropertiesInterface : CategoryPropertiesInterface = existingCategoryInterface.getProperties();
                if (jre.lang.JavaObject.compareTo(categoryInterface.getProperties().getValue(), categoryPropertiesInterface.getValue()) == 0) {
                    removalVector.add(existingCategoryInterface);
                    bool_return = true;
                    break;
                }
            }
        }
        this.removal(removalVector);
        return bool_return;
    }

    // throws Exception
    public function isLeaf() : Bool {
        if (this.childCategoryVector == null) {
            throw new jre.lang.JavaException("Category Error");
        }
        if (this.childCategoryVector.size() == 0) {
            return true;
        } else {
            return false;
        }
    }

    public function getProperties() : CategoryPropertiesInterface {
        return this.categoryPropertiesInterface;
    }

    public function setProperties(categoryPropertiesInterface : CategoryPropertiesInterface) : Void {
        this.categoryPropertiesInterface = categoryPropertiesInterface;
    }

    public function getHierarchy() : CategoryHierarchyInterface {
        return this.categoryHierarchyInterface;
    }

    public function setHierarchy(categoryHierarchyInterface : CategoryHierarchyInterface) : Void {
        this.categoryHierarchyInterface = categoryHierarchyInterface;
    }

    public function isValid(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.isValid_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: isValid");
    }

    // throws Exception
    // synchronized
    public function isValid_() : Null<Bool> {
        if (!jre.lang.JavaObject.booleanValue(this.categoryPropertiesInterface.isValid())) {
            return false;
        }
        final size : Int = this.childCategoryVector.size();
        for (index in 0...size) {
            var anyType : Any = this.childCategoryVector.get(index);
            if (this.PROPERTIES == this.typeVector.get(index)) {
                var categoryPropertiesInterface : CategoryPropertiesInterface = (cast anyType : CategoryPropertiesInterface);
                if (!jre.lang.JavaObject.booleanValue(categoryPropertiesInterface.isValid())) {
                    return false;
                }
            } else if (this.CATEGORY == this.typeVector.get(index)) {
                var categoryInterface : CategoryInterface = (cast anyType : CategoryInterface);
                if (!jre.lang.JavaObject.booleanValue(categoryInterface.isValid())) {
                    return false;
                }
            }
        }
        return true;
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

    public function toHashMap(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toHashMap_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toHashMap");
    }

    // throws Exception
    public function toHashMap_() : HashMap<Dynamic, Dynamic> {
        var categoryHashMap : HashMap<Dynamic, Dynamic> = this.categoryPropertiesInterface.toHashMap();
        return categoryHashMap;
    }

    public function toVector(...args : Dynamic) : Dynamic {
        if (args.length == 0) {
            return this.toVector_();
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: toVector");
    }

    // throws Exception
    public function toVector_() : BasicArrayList {
        var categoryVector : BasicArrayList = this.categoryPropertiesInterface.toVector();
        categoryVector.add(this.childCategoryVector);
        return categoryVector;
    }

    // throws Exception
    public function log() : Void {
        if (LogConfigTypes.LOGGING.contains(LogConfigTypeFactory.getInstance().CATEGORY)) {
            var stringBuffer : StringMaker = new StringMaker();
            stringBuffer.append("Category Name: ");
            stringBuffer.append(this.categoryPropertiesInterface.getValue());
            stringBuffer.append("\nPath = ");
            stringBuffer.append(Std.string(this.getPath()));
            stringBuffer.append("\nFile Path: ");
            stringBuffer.append(Std.string(this.getFilePath()));
            this.logUtil.putF(Std.string(stringBuffer), this, "log()");
        }
    }

}

