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
package org.allbinary.business.category.properties.root;

import jre.util.HashMap;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
import org.allbinary.business.category.CategoryData;
import org.allbinary.business.category.hierarchy.CategoryHierarchyInterface;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.io.path.AbPath;
import org.allbinary.logic.io.path.AbPathData;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class RootCategoryPropertiesAbstract implements RootCategoryPropertiesInterface {
    private final category : String = CategoryData.getInstance().ROOTCATEGORY;
    private final fileName : String;
    public function new() {
        this.fileName = this.category + jre.lang.JavaField.text(AbPathData.getInstance().EXTENSION_SEP) + jre.lang.JavaField.text(CategoryData.getInstance().UNCRYPTED_EXTENSION);
    }

    public function getKey() : Any {
        return (cast this.getValue() : Any);
    }

    public function getValue() : String {
        return this.category;
    }

    // throws Exception
    public function setValue(value : String) : Void {
        throw new jre.lang.JavaException("No Value Allowed");
    }

    public function setRootFilePath(...args : Dynamic) : Dynamic {
        if (args.length == 1 && (args[0] == null || Std.isOfType(args[0], AbPath))) {
            this.setRootFilePath_AbPath(args[0]);
            return null;
        }
        if (args.length == 1) {
            this.setRootFilePath_String(args[0]);
            return null;
        }
        throw new jre.lang.IllegalArgumentException("No matching overload: setRootFilePath");
    }

    // throws Exception
    public function setRootFilePath_AbPath(value : AbPath) : Void {
        throw new jre.lang.JavaException();
    }

    // throws Exception
    public function setRootFilePath_String(value : String) : Void {
        throw new jre.lang.JavaException("No Value Allowed");
    }

    // throws Exception
    public function getRootFilePath() : AbPath {
        throw new jre.lang.JavaException("No Value Allowed");
    }

    // throws Exception
    public function isRealRoot() : Bool {
        throw new jre.lang.JavaException("No A Real Root");
    }

    // throws Exception
    public function isRoot() : Bool {
        throw new jre.lang.JavaException("Root but not implemented");
    }

    // throws Exception
    public function getWebAppPath(categoryHierarchyInterface : CategoryHierarchyInterface) : String {
        throw new jre.lang.JavaException("Not Root");
    }

    public function getPath(categoryHierarchyInterface : CategoryHierarchyInterface) : AbPath {
        return AbPath.createAbPath();
    }

    public function getFileName() : String {
        return this.fileName;
    }

    public function isValid() : Null<Bool> {
        return true;
    }

    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        var categoryHashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        categoryHashMap.put(CategoryData.getInstance().NAME, this.category);
        return categoryHashMap;
    }

    public function toVector() : BasicArrayList {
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

    // throws Exception
    public function validationInfo() : String {
        return null;
    }

}

