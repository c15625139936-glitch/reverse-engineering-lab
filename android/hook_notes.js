'use strict';
Java.perform(function () {
  // 1) MainActivity.onCreate（连通性）
  try {
    var MainActivity = Java.use('personal.notes.touch.MainActivity');
    MainActivity.onCreate.overload('android.os.Bundle').implementation = function (b) {
      console.log('[MainActivity] onCreate, bundle=' + b);
      this.onCreate(b);
    };
    console.log('[hook] MainActivity.onCreate OK');
  } catch (e) { console.log('[hook][fail] MainActivity: ' + e); }

  // 2) NoteEntity 主构造（12 参；同 id 只打印一次）
  try {
    var NoteEntity = Java.use('personal.notes.touch.data.db.entity.NoteEntity');
    var ctor = NoteEntity.$init.overload(
      'java.lang.String','java.lang.String','java.lang.String','boolean','boolean',
      'java.lang.String','long','long','java.lang.String','int',
      'java.lang.String','int');
    var seen = {};
    ctor.implementation = function (id,title,folderId,favorite,deleted,coverPath,createdAt,updatedAt,content,pageCount,pageType,lastPageIndex) {
      if (!seen[id]) {
        seen[id] = true;
        console.log('==== NoteEntity.<init> ====');
        console.log('  id=' + id + '  title=' + title);
        console.log('  folderId=' + folderId + '  pageType=' + pageType + '  pageCount=' + pageCount + '  lastPage=' + lastPageIndex);
        console.log('  favorite=' + favorite + '  deleted=' + deleted + '  coverPath=' + coverPath);
      }
      this.$init(id,title,folderId,favorite,deleted,coverPath,createdAt,updatedAt,content,pageCount,pageType,lastPageIndex);
    };
    console.log('[hook] NoteEntity.<init> OK');
  } catch (e) { console.log('[hook][fail] NoteEntity: ' + e); }

  // 3) NoteRepository.createNote 主方法（3 String + Continuation，观察入参）
  try {
    var Repo = Java.use('personal.notes.touch.data.repo.NoteRepository');
    var m = Repo.createNote.overload('java.lang.String','java.lang.String','java.lang.String','kotlin.coroutines.Continuation');
    m.implementation = function (a0,a1,a2,cont) {
      console.log('==== NoteRepository.createNote ====');
      console.log('  title=' + a0 + '  folderId=' + a1 + '  pageType=' + a2);
      return this.createNote(a0,a1,a2,cont);
    };
    console.log('[hook] NoteRepository.createNote OK');
  } catch (e) { console.log('[hook][fail] createNote: ' + e); }
});
