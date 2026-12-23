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
package org.allbinary.logic.communication.smtp.configuration.user.event;

import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.allbinary.logic.StdUtil;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

class UserEmailEventConfigurationView implements DomNodeInterface {
    private var userEmailEventConfigurationInterface : UserEmailEventConfigurationInterface = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(UserEmailEventConfigurationView);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Node" : (args[0] == null || Std.isOfType(args[0], Node)))) {
            final node : Node = args[0];
            this._newUserEmailEventConfigurationView0(node);
        }
        else if (args.length == 1) {
            final userEmailEventConfigurationInterface : UserEmailEventConfigurationInterface = args[0];
            this._newUserEmailEventConfigurationView1(userEmailEventConfigurationInterface);
        }
    }

    private function _newUserEmailEventConfigurationView0(node : Node) : Void {
        var childNodeList : NodeList = node.getChildNodes();
        var hashMap : HashMap<Dynamic, Dynamic> = StdUtil.getInstance().createHashMap();
        var name : String = DomNodeHelper.getTextNodeValue(UserEmailEventConfigurationData.NAME, childNodeList);
        hashMap.put(UserEmailEventConfigurationData.NAME, name);
        var eventListenerClassPath : String = DomNodeHelper.getTextNodeValue(UserEmailEventConfigurationData.LISTENER_CLASSPATH, childNodeList);
        hashMap.put(UserEmailEventConfigurationData.LISTENER_CLASSPATH, eventListenerClassPath);
        this.setUserEmailEventConfigurationInterface((cast new UserEmailEventConfiguration(hashMap) : UserEmailEventConfigurationInterface));
    }

    private function _newUserEmailEventConfigurationView1(userEmailEventConfigurationInterface : UserEmailEventConfigurationInterface) : Void {
        this.setUserEmailEventConfigurationInterface(userEmailEventConfigurationInterface);
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var userEmailEventConfigurationMapping : UserEmailEventConfigurationMapping = new UserEmailEventConfigurationMapping(this.getUserEmailEventConfigurationInterface());
        var hashMap : HashMap<Dynamic, Dynamic> = userEmailEventConfigurationMapping.toHashMap();
        var node : Node = ModDomHelper.createNameValueNodes(document, UserEmailEventConfigurationData.NAME, hashMap);
        return node;
    }

    public function getUserEmailEventConfigurationInterface() : UserEmailEventConfigurationInterface {
        return this.userEmailEventConfigurationInterface;
    }

    public function setUserEmailEventConfigurationInterface(userEmailEventConfigurationInterface : UserEmailEventConfigurationInterface) : Void {
        this.userEmailEventConfigurationInterface = userEmailEventConfigurationInterface;
    }

}

