import Trie "mo:base/Trie";
import Nat "mo:base/Nat";
import Nat32 "mo:base/Nat32";
import Text "mo:base/Text";

module {
  public type TokenId = Nat;
  public type Usuario = Text;

  public class NFT() {
    private var nextId: Nat = 0;
    private var ownerMap: Trie.Trie<TokenId, Usuario> = Trie.empty();

    private func clave(id: TokenId): Trie.Key<TokenId> {
      { key = id; hash = Nat32.fromNat(id) };
    };

    // mint síncrono dentro del mismo canister
    public func mint(usuario: Usuario): TokenId {
      let id = nextId;
      nextId += 1;
      let (nuevoTrie, _) = Trie.put(ownerMap, clave(id), Nat.equal, usuario);
      ownerMap := nuevoTrie;
      id
    };

    public func transferir(id: TokenId, nuevo: Usuario): Bool {
      let actual = Trie.get(ownerMap, clave(id), Nat.equal);
      switch (actual) {
        case (?_) {
          let (nuevoTrie, _) = Trie.put(ownerMap, clave(id), Nat.equal, nuevo);
          ownerMap := nuevoTrie;
          true
        };
        case null false;
      }
    };

    public func duenioDe(id: TokenId): ?Usuario {
      Trie.get(ownerMap, clave(id), Nat.equal)
    };
  };
}
