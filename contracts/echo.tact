contract Echo {
  owner: Address;
  last: Cell;

  init(ownerAddress: Address) {
    self.owner = ownerAddress;
    self.last = emptyCell();
  }

  receive(msg: Slice) {
    // Only the owner is allowed to update the stored message
    require(sender() == self.owner, "Only owner can update");
    self.last = msg.asCell();
  }

  get fun get_last(): Slice {
    return self.last.beginParse();
  }
}