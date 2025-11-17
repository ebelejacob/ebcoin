(impl-trait 'SP3FBR2AGK21Q4FZ1YKV0YJ6K0SY5M8G8G0M1C1ZQ.sip-010-ft-standard.sip-010-trait)

(define-fungible-token ebcoin)

(define-data-var token-name (string-ascii 32) "Ebcoin")
(define-data-var token-symbol (string-ascii 10) "EBC")
(define-data-var token-decimals uint u6)

(define-data-var total-supply uint u0)

(define-constant ERR-NOT-AUTHORIZED (err u100))
(define-constant ERR-INSUFFICIENT-BALANCE (err u101))

(define-read-only (get-name)
  (ok (var-get token-name)))

(define-read-only (get-symbol)
  (ok (var-get token-symbol)))

(define-read-only (get-decimals)
  (ok (var-get token-decimals)))

(define-read-only (get-balance (who principal))
  (ok (ft-get-balance ebcoin who)))

(define-read-only (get-total-supply)
  (ok (var-get total-supply)))

(define-public (transfer (amount uint) (sender principal) (recipient principal))
  (begin
    (if (not (is-eq tx-sender sender))
        ERR-NOT-AUTHORIZED
        (let ((res (ft-transfer? ebcoin amount sender recipient)))
          (match res
            ok (ok true)
            err ERR-INSUFFICIENT-BALANCE)))))

(define-public (mint (amount uint) (recipient principal))
  (begin
    (if (not (is-eq tx-sender (contract-owner)))
        ERR-NOT-AUTHORIZED
        (let ((res (ft-mint? ebcoin amount recipient)))
          (match res
            ok (begin
                 (var-set total-supply (+ (var-get total-supply) amount))
                 (ok true))
            err (err err))))))

(define-public (burn (amount uint) (owner principal))
  (begin
    (if (not (is-eq tx-sender owner))
        ERR-NOT-AUTHORIZED
        (let ((res (ft-burn? ebcoin amount owner)))
          (match res
            ok (begin
                 (var-set total-supply (- (var-get total-supply) amount))
                 (ok true))
            err ERR-INSUFFICIENT-BALANCE)))))
