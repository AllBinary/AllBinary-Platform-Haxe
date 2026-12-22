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
package org.allbinary.graphics.j2me.workarea;

//import javax.swing.JTree;
//import javax.swing.tree.DefaultMutableTreeNode;
//import javax.swing.tree.MutableTreeNode;
//import javax.swing.tree.TreePath;
import org.allbinary.graphics.j2me.workarea.canvas.CanvasTreeLabel;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEvent;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventService;
import org.allbinary.graphics.j2me.workarea.canvas.event.MyCanvasEventSource;
import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEvent;
import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventService;
import org.allbinary.graphics.j2me.workarea.tools.event.MyGraphicItemEventSource;
import org.allbinary.logic.communication.log.LogUtil;
import org.allbinary.string.CommonStrings;
import org.allbinary.util.BasicArrayList;
import org.allbinary.util.BasicArrayListD;
//import java.awt.GridLayout;
//import java.awt.event.MouseAdapter;
//import java.awt.event.MouseEvent;
//import javax.swing.JMenuItem;
//import javax.swing.JPanel;
//import javax.swing.JPopupMenu;
//import javax.swing.JScrollPane;
//import javax.swing.event.PopupMenuEvent;
//import javax.swing.event.PopupMenuListener;

@:allow(org.allbinary.graphics.j2me.workarea) class WAJTJP_Anon_initComponents_1_0d5tmpm implements PopupMenuListener {
    public var jouter : WorkAreaJTreeJPanel;
    public function new(jouter : WorkAreaJTreeJPanel) {
        this.jouter = jouter;
    }

    public function popupMenuCanceled(evt : PopupMenuEvent) : Void {
    }

    public function popupMenuWillBecomeInvisible(evt : PopupMenuEvent) : Void {
        jouter.itemJPopupMenuPopupMenuWillBecomeInvisible(evt);
    }

    public function popupMenuWillBecomeVisible(evt : PopupMenuEvent) : Void {
        jouter.itemJPopupMenuPopupMenuWillBecomeVisible(evt);
    }

}

