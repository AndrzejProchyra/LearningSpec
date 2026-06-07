Class {
	#name : 'ImdbFilmListPresenterTest',
	#superclass : 'TestCase',
	#instVars : [
		'presenter'
	],
	#category : 'ImdbApp',
	#package : 'ImdbApp'
}

{ #category : 'running' }
ImdbFilmListPresenterTest >> setUp [

	super setUp.

	ImdbFilm reset.
	ImdbFilm addET
]

{ #category : 'running' }
ImdbFilmListPresenterTest >> tearDown [

	presenter ifNotNil: [ presenter delete ].
	super tearDown
]

{ #category : 'tests' }
ImdbFilmListPresenterTest >> testFilmThenDetailIsBlankInitially [

	| detail |
	presenter := ImdbFilmListPresenter new.
	presenter open.
	detail := presenter detail.

	self assert: detail name isEmpty.
	self assert: detail director isEmpty.
	self assert: detail year isEmpty
]

{ #category : 'tests' }
ImdbFilmListPresenterTest >> testListIsSingleSelection [

	presenter := ImdbFilmListPresenter new.
	presenter open.

	self deny: presenter filmList isMultipleSelection
]

{ #category : 'tests' }
ImdbFilmListPresenterTest >> testNoSelectionClearsDetails [

	| name |
	presenter := ImdbFilmListPresenter new.
	presenter open.

	presenter clickFilmAtIndex: 1.

	name := presenter detail name.
	self deny: name isEmpty.
	self assert: presenter filmList listSize equals: 1.

	presenter clickFilmAtIndex: 2.
	self assertEmpty: presenter detail name
]

{ #category : 'tests' }
ImdbFilmListPresenterTest >> testWhenSelectingOneFilmThenDetailIsUpdated [

	| detail |
	presenter := ImdbFilmListPresenter new.
	presenter open.
	detail := presenter detail.

	presenter clickFilmAtIndex: 1.

	self assert: detail name equals: 'E.T.'.
	self assert: detail director equals: 'Steven Spielberg'.
	self assert: detail year equals: '1982'.
	presenter delete
]
