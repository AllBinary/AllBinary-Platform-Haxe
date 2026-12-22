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
package org.allbinary.gui.dialog;

import org.allbinary.thread.ARunnable;
import jre.awt.EventQueue;
import jre.awt.Frame;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.GroupLayout;
//import javax.swing.JButton;
//import javax.swing.JDialog;
//import javax.swing.JFrame;
//import javax.swing.JLabel;
//import javax.swing.WindowConstants;

@:allow(org.allbinary.gui.dialog) class BasicTextJDialog extends JDialog {
    private var closeListenerInterface : CloseJDialogListenerInterface = null;
    public function new(...args : Dynamic) {
        var jdeclared = jre.lang.JavaConstructorTypes.take(BasicTextJDialog);
        if (args.length == 3) {
            final parent : Frame = args[0];
            final modal : Bool = args[1];
            final text : String = args[2];
            super(parent, modal);
            this._newBasicTextJDialog0(parent, modal, text);
        }
        else if (args.length == 1) {
            final text : String = args[0];
            super();
            this._newBasicTextJDialog1(text);
        }
    }

    private function _newBasicTextJDialog0(parent : Frame, modal : Bool, text : String) : Void {
        this.initComponents();
        this.setText(text);
    }

    public function setText(text : String) : Void {
        this.textJLabel.setText(text);
    }

    public function addCloseListener(closeListenerInterface : CloseJDialogListenerInterface) : Void {
        this.closeListenerInterface = closeListenerInterface;
    }

    private function _newBasicTextJDialog1(text : String) : Void {
        this.initComponents();
        this.textJLabel.setText(text);
    }

    private function initComponents() : Void {
        this.jButton1 = new JButton();
        this.textJLabel = new JLabel();
        setDefaultCloseOperation(WindowConstants.DISPOSE_ON_CLOSE);
        this.jButton1.setText("OK");
        jButton1.addActionListener(new BasicTextJDialog_Anon_initComponents_1(this));
        this.textJLabel.setText("No Text Set");
        var layout : GroupLayout = new GroupLayout(getContentPane());
        getContentPane().setLayout(layout);
        layout.setHorizontalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGap(80, 80, 80).addComponent(jButton1)).addGroup(layout.createSequentialGroup().addContainerGap().addComponent(textJLabel, GroupLayout.DEFAULT_SIZE, 184, Short.MAX_VALUE))).addContainerGap()));
        layout.setVerticalGroup(layout.createParallelGroup(GroupLayout.Alignment.LEADING).addGroup(layout.createSequentialGroup().addGap(20, 20, 20).addComponent(textJLabel, GroupLayout.PREFERRED_SIZE, 20, GroupLayout.PREFERRED_SIZE).addGap(30, 30, 30).addComponent(jButton1)));
        pack();
    }

    private function jButton1ActionPerformed(evt : ActionEvent) : Void {
        this.setVisible(false);
        if (this.closeListenerInterface != null) {
            this.closeListenerInterface.onClose();
        }
    }

    public static function main(args : haxe.ds.Vector<String>) : Void {
        EventQueue.invokeLater(new BasicTextJDialog_Anon_main_1());
    }

    private var jButton1 : JButton = null;
    private var textJLabel : JLabel = null;
}

