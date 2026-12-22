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
package org.allbinary.graphics.j2me.dialog;

import jre.awt.Dimension;
//import java.awt.GridLayout;
//import java.awt.event.ActionEvent;
//import java.awt.event.ActionListener;
//import javax.swing.JTextField;
//import javax.swing.JButton;
//import javax.swing.JLabel;
import org.allbinary.graphics.j2me.GraphicsException;
import org.allbinary.graphics.j2me.MyFrame;
import org.allbinary.graphics.j2me.workarea.WorkAreaJPanel;
import org.allbinary.graphics.j2me.workarea.WorkAreaJPanelInterface;
import jre.awt.Frame;
//import java.awt.event.WindowAdapter;
import jre.awt.event.WindowEvent;
//import javax.swing.JDialog;

@:allow(org.allbinary.graphics.j2me.dialog) class NewWorkAreaJDialog extends JDialog {
    private var parent : MyFrame = null;
    private var dimension : Dimension = null;
    private var xSizeJTextField : JTextField = null;
    private var ySizeJTextField : JTextField = null;
    private var nameJTextField : JTextField = null;
    public function new(parent : MyFrame, modal : Bool, dimension : Dimension, newName : String) {
        super((cast parent : Frame), modal);
        try {
            this.initComponents();
            this.parent = parent;
            this.xSizeJTextField = new JTextField("12");
            this.ySizeJTextField = new JTextField("12");
            this.nameJTextField = new JTextField(newName);
            this.dimension = dimension;
            var submitButton : JButton = new JButton("Ok");
            submitButton.addActionListener(new NewWorkAreaJDialog_Anon_init_1(this));
            this.setSize(150, 100);
            this.getContentPane().setLayout(new GridLayout(5, 2));
            this.getContentPane().add(new JLabel("Please enter"));
            this.getContentPane().add(new JLabel(" the size."));
            this.getContentPane().add(new JLabel("Name:"));
            this.getContentPane().add(this.nameJTextField);
            this.getContentPane().add(new JLabel("X: "));
            this.getContentPane().add(this.xSizeJTextField);
            this.getContentPane().add(new JLabel("Y: "));
            this.getContentPane().add(this.ySizeJTextField);
            this.getContentPane().add(submitButton);
            this.show();
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

    // throws Exception
    private function disposeNewDialog() : Void {
        try {
            var canvasWidth : Null<Int> = this.xSizeJTextField.getText();
            var canvasHeight : Null<Int> = this.ySizeJTextField.getText();
            var newName : String = this.nameJTextField.getText();
            if (newName == null) {
                throw new GraphicsException("No Name", this, "disposeNewDialog");
            }
            var workAreaJPanel : WorkAreaJPanel = new WorkAreaJPanel(newName, this.dimension, jre.lang.JavaNumber.toInt(canvasWidth), jre.lang.JavaNumber.toInt(canvasHeight));
            workAreaJPanel.setLayout(new GridLayout(1, 1));
            this.parent.add((cast workAreaJPanel : WorkAreaJPanelInterface));
            this.dispose();
        } catch (e : haxe.Exception) {
            throw e;
        }
    }

    private function initComponents() : Void {
        addWindowListener(new NewWorkAreaJDialog_Anon_initComponents_1(this));
        pack();
    }

    private function closeDialog(evt : WindowEvent) : Void {
        setVisible(false);
        dispose();
    }

    public static function main(args : haxe.ds.Vector<String>) : Void {
        try {
            new NewWorkAreaJDialog(new MyFrame(), true, new Dimension(100, 100), "testing").show();
        } catch (e : haxe.Exception) {
        }
    }

}

