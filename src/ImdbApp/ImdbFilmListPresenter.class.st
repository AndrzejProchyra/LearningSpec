Class {
	#name : 'ImdbFilmListPresenter',
	#superclass : 'SpPresenter',
	#instVars : [
		'filmList',
		'detail'
	],
	#category : 'ImdbApp',
	#package : 'ImdbApp'
}

{ #category : 'adding' }
ImdbFilmListPresenter >> addFilm [

	| dialog windowPresenter film |
	dialog := ImdbFilmPresenter newApplication: self application.
	windowPresenter := dialog openModal.
	windowPresenter isOk ifFalse: [ ^ self ].

	film := ImdbFilm new
		        name: dialog name;
		        director: dialog director;
		        year: dialog year.
	ImdbFilm addFilm: film.
	self updatePresenter
]

{ #category : 'testing - support' }
ImdbFilmListPresenter >> clickFilmAtIndex: anIndex [

	filmList clickAtIndex: anIndex
]

{ #category : 'initialization' }
ImdbFilmListPresenter >> connectPresenters [

	filmList transmitTo: detail
]

{ #category : 'layout' }
ImdbFilmListPresenter >> defaultLayout [

	^ SpBoxLayout newTopToBottom
		  add: filmList;
		  add: detail;
		  yourself
]

{ #category : 'testing - support' }
ImdbFilmListPresenter >> detail [

	^ detail
]

{ #category : 'testing - support' }
ImdbFilmListPresenter >> filmList [

	^ filmList
]

{ #category : 'initialization' }
ImdbFilmListPresenter >> initializePresenters [

	filmList := self newTable
		            addColumn:
			            (SpStringTableColumn title: 'Name' evaluated: #name);
		            addColumn:
			            (SpStringTableColumn
				             title: 'Director'
				             evaluated: #director);
		            addColumn:
			            (SpStringTableColumn title: 'Year' evaluated: #year);
		            yourself.
	detail := self instantiate: ImdbFilmPresenter.
	detail editable: false
]

{ #category : 'initialization' }
ImdbFilmListPresenter >> initializeWindow: aWindowPresenter [

	| addButton toolbar |
	super initializeWindow: aWindowPresenter.
	addButton := self newToolbarButton
		             label: 'Add film';
		             icon: (self iconNamed: #smallAdd);
		             action: [ self addFilm ];
		             yourself.
	toolbar := self newToolbar
		           add: addButton;
		           yourself.
	aWindowPresenter
		title: 'Mini IMDB';
		initialExtent: 600 @ 400;
		toolbar: toolbar
]

{ #category : 'layout' }
ImdbFilmListPresenter >> listBelowLayout [

	^ SpBoxLayout newTopToBottom
		  add: detail;
		  add: filmList;
		  yourself
]

{ #category : 'layout' }
ImdbFilmListPresenter >> listOnlyLayout [

	^ SpBoxLayout newTopToBottom
		  add: filmList;
		  yourself
]

{ #category : 'initialization' }
ImdbFilmListPresenter >> updatePresenter [

	filmList items: ImdbFilm films
]
