Class {
	#name : 'PpChecklist',
	#superclass : 'Object',
	#instVars : [
		'title',
		'items'
	],
	#classVars : [
		'Pad'
	],
	#category : 'ProjectProject-Core-Checklists',
	#package : 'ProjectProject',
	#tag : 'Core-Checklists'
}

{ #category : 'adding' }
PpChecklist class >> addFromClipboard [
	"This is an easy way to create a new checklist, because one can make the list anywhere text can be typed (e.g. a playground, text editor, browser URL bar lol). Just put each item on a separate line and copy to the system clipboard"
	
	<script>
	^ self pad add: (self fromString: Clipboard clipboardText asString)
]

{ #category : 'adding' }
PpChecklist class >> fromString: aString [

	| lines result |
	result := PpChecklist new.
	lines := aString lines.
	
	result title: lines first.
	
	lines allButFirst do: [ :e |
		| item |
		item := PpChecklistItem new
			description: e trimBoth;
			yourself.
		result items add: item ].
		
	^ result
]

{ #category : 'world menu' }
PpChecklist class >> menuCommandOn: aBuilder [ 
	"Add a custom menu item to the world menu"	
	<worldMenu> 
	
	(aBuilder item: #'Checklists') with: [
		(aBuilder item: #'Browse')
			action: [ PpChecklist pad inspect ].
		(aBuilder item: #'Add from clipboard')
			action: [ PpChecklist addFromClipboard inspect ] ].

]

{ #category : 'accessing' }
PpChecklist class >> pad [
	^ Pad ifNil: [ Pad := OrderedCollection new ]
]

{ #category : 'accessing' }
PpChecklist class >> pad: anObject [
	Pad := anObject
]

{ #category : 'persistence' }
PpChecklist class >> restoreFrom: anObject [
	self pad: anObject.
]

{ #category : 'persistence' }
PpChecklist class >> spData [
	^ self pad
]

{ #category : 'adding' }
PpChecklist >> addItemNamed: aString [
	^ self items add: (PpChecklistItem new description: aString; yourself)
]

{ #category : 'accessing' }
PpChecklist >> items [
	^ items ifNil: [ items := OrderedCollection new ]
]

{ #category : 'accessing' }
PpChecklist >> items: anObject [
	items := anObject
]

{ #category : 'Magritte' }
PpChecklist >> itemsDescription [
	<magritteDescription>
	^ MAToManyRelationDescription new
		accessor: #items;
		classes: { PpChecklistItem };
		yourself
]

{ #category : 'accessing' }
PpChecklist >> itemsGtViewOn: aView [
	<gtView>
	
	^ aView list
		title: 'Items';
		items: [ self items ];
		actionUpdateButton
]

{ #category : 'adding' }
PpChecklist >> markdownString [
	
	^ String streamContents: [ :str |
		str << '# ' << self title; crlf.
		
		self items do: [ :itm | 
			str crlf << itm markdownString ] ]
]

{ #category : 'viewing' }
PpChecklist >> morphOpen [
	| panel win scrollpane |
	scrollpane := GeneralScrollPane new.
	scrollpane changeScrollerTableLayout.
	panel := PanelMorph new
		changeTableLayout;
		hResizing: #spaceFill;
		vResizing: #spaceFill;
		cellInset: 0 @ -7;
		yourself.
	scrollpane
		scrollTarget: panel;
		hResizing: #shrinkWrap;
		height: 400.
	self items do: [ :i | panel addMorphBack: i asMorph buildWithSpec ].
	scrollpane
		hResizing: #shrinkWrap;
		height: 400.
	win := scrollpane openInWindowLabeled: self title.
	win extent:  559.0@457.0
]

{ #category : 'Magritte' }
PpChecklist >> presentDescription [
	<magritteActionDescription>
	^ MAActionDescription new
		action: #morphOpen;
		yourself
]

{ #category : 'printing' }
PpChecklist >> printOn: aStream [
	title
		ifNotNil: [ aStream nextPutAll: title ]
		ifNil: [ 
			super printOn: aStream.
			items printElementsOn: aStream ].
]

{ #category : 'accessing' }
PpChecklist >> title [
	^ title
]

{ #category : 'accessing' }
PpChecklist >> title: anObject [
	title := anObject
]

{ #category : 'Magritte' }
PpChecklist >> titleDescription [
	<magritteDescription>
	^ MAStringDescription new
		accessor: #title;
		yourself
]
