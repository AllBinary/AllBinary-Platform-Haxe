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
package org.allbinary.input.automation.module.generic.configuration.profile.actions;

import jre.io.DataOutputStream;
import jre.io.File;
import jre.io.FileInputStream;
import jre.io.FileOutputStream;
import jre.util.HashMap;
import jre.util.Set;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.data.tree.dom.document.DomDocumentHelper;
import org.allbinary.data.tree.dom.document.XmlDocumentHelper;
import org.allbinary.data.tree.dom.document.mapping.DomDocumentMappingInterface;
import org.allbinary.input.automation.module.DefaultListModelHelper;
import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfiles;
import org.allbinary.logic.StdUtil;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.logic.io.file.CommonDataFileStrings;
import org.allbinary.logic.io.path.AbPath;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

class GenericProfileActions implements DomNodeInterface implements DomDocumentMappingInterface {
    public static final DEFAULT_PROFILE_ACTIONS_PATH : String = jre.lang.JavaField.text(GenericProfiles.DEFAULT_PROFILES_PATH) + "actions/";
    public var logUtil : LogUtil = LogUtil.getInstance();
    private var commonFileStrings : CommonDataFileStrings = CommonDataFileStrings.getInstance();
    private var name : String = null;
    private var genericProfileActionsJPanel : GenericProfileActionsJPanel = null;
    private var actionsDefaultListModelHelper : DefaultListModelHelper = null;
    private var hashMap : HashMap<Dynamic, Dynamic> = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(GenericProfileActions);
        if (args.length == 2) {
            final genericProfileActionsJPanel : GenericProfileActionsJPanel = args[0];
            final name : String = args[1];
            this._newGenericProfileActions0(genericProfileActionsJPanel, name);
        }
        else if (args.length == 3 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "GenericProfileActionsJPanel" : (args[0] == null || Std.isOfType(args[0], GenericProfileActionsJPanel))) && (jdeclared != null && jdeclared[1] != null ? jdeclared[1] == "AbPath" : (args[1] == null || Std.isOfType(args[1], AbPath))) && (jdeclared != null && jdeclared[2] != null ? jdeclared[2] == "String" : (args[2] == null || Std.isOfType(args[2], String)))) {
            final genericProfileActionsJPanel : GenericProfileActionsJPanel = args[0];
            final abPath : AbPath = args[1];
            final name : String = args[2];
            this._newGenericProfileActions1(genericProfileActionsJPanel, abPath, name);
        }
        else if (args.length == 3) {
            final genericProfileActionsJPanel : GenericProfileActionsJPanel = args[0];
            final fileInputStream : FileInputStream = args[1];
            final name : String = args[2];
            this._newGenericProfileActions2(genericProfileActionsJPanel, fileInputStream, name);
        }
    }

    private function _newGenericProfileActions0(genericProfileActionsJPanel : GenericProfileActionsJPanel, name : String) : Void {
        this.setName(name);
        this.init(genericProfileActionsJPanel);
        this.load();
    }

    private function _newGenericProfileActions1(genericProfileActionsJPanel : GenericProfileActionsJPanel, abPath : AbPath, name : String) : Void {
        this.setName(name);
        this.init(genericProfileActionsJPanel);
        this.load();
    }

    private function _newGenericProfileActions2(genericProfileActionsJPanel : GenericProfileActionsJPanel, fileInputStream : FileInputStream, name : String) : Void {
        this.setName(name);
        this.init(genericProfileActionsJPanel);
        this.fileInit(fileInputStream);
    }

    // throws Exception
    private function init(genericProfileActionsJPanel : GenericProfileActionsJPanel) : Void {
        this.setGenericProfileActionsJPanel(genericProfileActionsJPanel);
        this.actionsDefaultListModelHelper = new DefaultListModelHelper();
        this.setHashMap(new HashMap());
    }

    // throws Exception
    public function save() : Void {
        var idFile : FileOutputStream = new FileOutputStream(jre.lang.JavaField.text(GenericProfileActions.DEFAULT_PROFILE_ACTIONS_PATH) + getName() + jre.lang.JavaField.text(this.commonFileStrings._XML));
        var idOutData : DataOutputStream = new DataOutputStream(idFile);
        idOutData.writeBytes(XmlDocumentHelper.toString(this.toXmlDoc()));
    }

    public function getFile(name : String) : File {
        var fileName : String = DEFAULT_PROFILE_ACTIONS_PATH + name + jre.lang.JavaField.text(this.commonFileStrings._XML);
        return new File(fileName);
    }

    // throws Exception
    private function load() : Void {
        var file : File = this.getFile(getName());
        if (file.isFile()) {
            var idFile : FileInputStream = new FileInputStream(file);
            this.fileInit(idFile);
        } else {
            this.logUtil.putF("No Profile: " + file.getAbsolutePath(), this, "Contructor");
        }
    }

    // throws Exception
    private function fileInit(fileInputStream : FileInputStream) : Void {
        var bytes : haxe.ds.Vector<Int> = haxe.ds.Vector.fromArrayCopy([for (index in 0...100000) 0]);
        var length : Int = fileInputStream.read(bytes);
        var data : String = jre.lang.JavaString.fromBytes(bytes);
        var endIndex : Int = data.lastIndexOf(String.fromCharCode(">".code));
        var document : Document = DomDocumentHelper.create(data.substring(0, endIndex + 1));
        var nameNodeList : NodeList = document.getElementsByTagName(GenericProfileActionsData.NAME);
        this.logUtil.putF("Number Of Profiles Specified: " + nameNodeList.getLength(), this, "Contructor");
        for (index in 0...nameNodeList.getLength()) {
            var node : Node = nameNodeList.item(index);
            var nodeList : NodeList = node.getChildNodes();
            if (nodeList != null) {
                this.initActions(nodeList);
            } else {
                throw new jre.lang.JavaException(jre.lang.JavaField.text(GenericProfileActionData.NAME) + " Name Node Node Children");
            }
        }
        this.logUtil.putF("Loaded: " + this.getHashMap().size() + " Configuration Profile Action(s)", this, "Contructor");
        this.getDefaultListModelHelper().initDefaultModelList();
    }

    // throws Exception
    private function initActions(nodeList : NodeList) : Void {
        for (index in 0...nodeList.getLength()) {
            var actionNode : Node = nodeList.item(index);
            if (actionNode != null) {
                var genericConfigurationProfileAction : GenericProfileAction = new GenericProfileAction(this.getGenericProfileActionsJPanel().getGenericProfileActionJPanel(), actionNode);
                this.getHashMap().put(genericConfigurationProfileAction.getName(), genericConfigurationProfileAction);
                this.getDefaultListModelHelper().add(genericConfigurationProfileAction.getName());
            } else {
                throw new jre.lang.JavaException(jre.lang.JavaField.text(GenericProfileActionData.NAME) + " Node Null");
            }
        }
    }

    public function getDefaultListModelHelper() : DefaultListModelHelper {
        return this.actionsDefaultListModelHelper;
    }

    public function getAction(string : String) : GenericProfileAction {
        return (cast this.getHashMap().get(string) : GenericProfileAction);
    }

    // throws Exception
    public function add(name : String) : Void {
        var genericProfileAction : GenericProfileAction = new GenericProfileAction(name);
        this.getHashMap().put(genericProfileAction.getName(), genericProfileAction);
        this.getDefaultListModelHelper().add(genericProfileAction.getName());
        this.getDefaultListModelHelper().initDefaultModelList();
        this.save();
    }

    // throws Exception
    public function remove(name : String) : Void {
        this.getHashMap().remove(name);
        this.getDefaultListModelHelper().remove(name);
        this.getDefaultListModelHelper().initDefaultModelList();
        this.save();
    }

    public function toHashMap() : HashMap<Dynamic, Dynamic> {
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        this.logUtil.putF("HashMap: " + Std.string(hashMap), this, "toHashMap()");
        return hashMap;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var node : Node = document.createElement(GenericProfileActionsData.NAME);
        var set : Set<Dynamic> = this.getHashMap().keySet();
        final actionNameArray : haxe.ds.Vector<Any> = set.toArray();
        final size : Int = actionNameArray.length;
        for (index in 0...size) {
            var nextActionName : String = (cast actionNameArray[index] : String);
            var nextGenericProfileAction : GenericProfileAction = (cast this.getAction(nextActionName) : GenericProfileAction);
            node.appendChild(nextGenericProfileAction.toXmlNode(document));
        }
        return node;
    }

    // throws Exception
    public function toXmlDoc() : Document {
        var document : Document = DomDocumentHelper.create();
        var node : Node = this.toXmlNode(document);
        document.appendChild(node);
        return document;
    }

    public function getGenericProfileActionsJPanel() : GenericProfileActionsJPanel {
        return this.genericProfileActionsJPanel;
    }

    public function setGenericProfileActionsJPanel(genericProfileActionsJPanel : GenericProfileActionsJPanel) : Void {
        this.genericProfileActionsJPanel = genericProfileActionsJPanel;
    }

    public function getHashMap() : HashMap<Dynamic, Dynamic> {
        return this.hashMap;
    }

    public function setHashMap(hashMap : HashMap<Dynamic, Dynamic>) : Void {
        this.hashMap = hashMap;
    }

    public function getName() : String {
        return this.name;
    }

    public function setName(name : String) : Void {
        this.name = name;
    }

}

