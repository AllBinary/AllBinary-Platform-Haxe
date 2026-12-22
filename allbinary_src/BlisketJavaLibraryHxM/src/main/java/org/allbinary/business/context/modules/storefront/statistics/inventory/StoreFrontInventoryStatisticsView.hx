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
package org.allbinary.business.context.modules.storefront.statistics.inventory;

import jre.util.HashMap;
import org.allbinary.data.tree.dom.DomNodeInterface;
import org.allbinary.data.tree.dom.ModDomHelper;
import org.w3c.dom.Document;
import org.w3c.dom.Node;

class StoreFrontInventoryStatisticsView implements DomNodeInterface {
    private var storeFrontInventoryStatisticsInterface : StoreFrontInventoryStatisticsInterface;
    public function new(storeFrontInventoryStatisticsInterface : StoreFrontInventoryStatisticsInterface) {
        this.storeFrontInventoryStatisticsInterface = storeFrontInventoryStatisticsInterface;
    }

    // throws Exception
    public function toXmlNode(document : Document) : Node {
        var hashMap : HashMap<Dynamic, Dynamic> = this.storeFrontInventoryStatisticsInterface.toHashMap();
        var node : Node = ModDomHelper.createNameValueNodes(document, StoreFrontInventoryStatisticsData.getInstance().NAME, hashMap);
        return node;
    }

}

