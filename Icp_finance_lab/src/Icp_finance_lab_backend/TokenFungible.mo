import Trie "mo:base/Trie";
import Text "mo:base/Text";
import Nat "mo:base/Nat";

module {
  public type Cuenta = Text;

  public class TokenFungible() {
    private var balances: Trie.Trie<Cuenta, Nat> = Trie.empty();

    private func clave(cuenta: Cuenta): Trie.Key<Cuenta> {
      { key = cuenta; hash = Text.hash(cuenta) };
    };

    // mint es síncrono dentro del mismo canister
    public func mint(to: Cuenta, cantidad: Nat): () {
      let actual = Trie.get(balances, clave(to), Text.equal);
      let nuevoSaldo = switch (actual) {
        case (?s) s + cantidad;
        case null cantidad;
      };
      let (nuevoTrie, _) = Trie.put(balances, clave(to), Text.equal, nuevoSaldo);
      balances := nuevoTrie;
    };

    // transferir es síncrono dentro del mismo canister
    public func transferir(from: Cuenta, to: Cuenta, cantidad: Nat): Bool {
      let saldoFrom = Trie.get(balances, clave(from), Text.equal);
      switch (saldoFrom) {
        case (?s) if (s >= cantidad) {
          let saldoTo = switch (Trie.get(balances, clave(to), Text.equal)) {
            case (?dest) dest + cantidad;
            case null cantidad;
          };
          let (t1, _) = Trie.put(balances, clave(from), Text.equal, s - cantidad);
          let (t2, _) = Trie.put(t1, clave(to), Text.equal, saldoTo);
          balances := t2;
          true
        } else false;
        case null false;
      }
    };

    // balanceOf devuelve Nat de forma síncrona
    public func balanceOf(cuenta: Cuenta): Nat {
      switch (Trie.get(balances, clave(cuenta), Text.equal)) {
        case (?s) s;
        case null 0;
      }
    };
  };
}
