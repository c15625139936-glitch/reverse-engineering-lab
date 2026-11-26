Java.perform(function () {
  var Repo = Java.use('personal.notes.touch.data.repo.NoteRepository');
  Repo.class.getDeclaredMethods().forEach(function (m) {
    if (m.getName().indexOf('createNote') === 0) {
      var ps = m.getParameterTypes(), types = [];
      for (var i = 0; i < ps.length; i++) types.push(ps[i].getName());
      console.log('Repo.' + m.getName() + '(' + types.join(', ') + ')');
    }
  });
  var NE = Java.use('personal.notes.touch.data.db.entity.NoteEntity');
  NE.class.getDeclaredConstructors().forEach(function (c) {
    var ps = c.getParameterTypes(), types = [];
    for (var i = 0; i < ps.length; i++) types.push(ps[i].getName());
    console.log('NoteEntity.<init>(' + types.join(', ') + ')');
  });
});
