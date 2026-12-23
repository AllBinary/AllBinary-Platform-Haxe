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
package org.allbinary.logic.communication.smtp.configuration.server;

import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomNodeHelper;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.w3c.dom.Document;
import org.w3c.dom.Node;
import org.w3c.dom.NodeList;

class EmailServerConfigurationView implements DomNodeInterface {
    private var emailServerConfigurationInterface : EmailServerConfigurationInterface;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(EmailServerConfigurationView);
        if (args.length == 1 && (jdeclared != null && jdeclared[0] != null ? jdeclared[0] == "Node" : (args[0] == null || Std.isOfType(args[0], Node)))) {
            final node : Node = args[0];
            this._newEmailServerConfigurationView0(node);
        }
        else if (args.length == 1) {
            final emailServerConfigurationInterface : EmailServerConfigurationInterface = args[0];
            this._newEmailServerConfigurationView1(emailServerConfigurationInterface);
        }
    }

    private function _newEmailServerConfigurationView0(node : Node) : Void {
        var childNodeList : NodeList = node.getChildNodes();
        var server : String = DomNodeHelper.getTextNodeValue(EmailServerConfigurationData.SERVER, childNodeList);
        var accountName : String = DomNodeHelper.getTextNodeValue(EmailServerConfigurationData.ACCOUNT, childNodeList);
        var password : String = DomNodeHelper.getTextNodeValue(EmailServerConfigurationData.PASSWORD, childNodeList);
        this.emailServerConfigurationInterface = (cast new EmailServerConfiguration(accountName, password, server) : EmailServerConfigurationInterface);
    }

    private function _newEmailServerConfigurationView1(emailServerConfigurationInterface : EmailServerConfigurationInterface) : Void {
        this.emailServerConfigurationInterface = emailServerConfigurationInterface;
    }

    public function getEmailConfigurationInterface() : EmailServerConfigurationInterface {
        return this.emailServerConfigurationInterface;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var emailConfigurationMapping : EmailServerConfigurationMapping = new EmailServerConfigurationMapping(this.emailServerConfigurationInterface);
        var hashMap : HashMap<Dynamic, Dynamic> = emailConfigurationMapping.toHashMap();
        var node : Node = ModDomHelper.createNodeWithValueNodes(document, EmailServerConfigurationData.NAME, hashMap);
        return node;
    }

}

