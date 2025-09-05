contract Echo {
  last: Cell;

  init() {
    self.last = emptyCell();
  }

  receive(msg: Slice) {
    self.last = msg.asCell();
  }

  get fun get_last(): Slice {
    return self.last.beginParse();
  }
}