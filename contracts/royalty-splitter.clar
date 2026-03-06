;; Digital Royalty Splitter Contract
;; Manages copyright ownership and automatic royalty distribution for creative works

;; Constants
(define-constant contract-owner tx-sender)
(define-constant err-owner-only (err u100))
(define-constant err-not-found (err u101))
(define-constant err-already-exists (err u102))
(define-constant err-invalid-percentage (err u103))
(define-constant err-insufficient-balance (err u104))
(define-constant err-invalid-amount (err u105))
(define-constant err-unauthorized (err u106))
(define-constant err-invalid-shares (err u107))
(define-constant err-no-owners (err u108))
(define-constant err-transfer-failed (err u109))

;; Data Variables
(define-data-var work-counter uint u0)
(define-data-var total-works-registered uint u0)
(define-data-var total-revenue-distributed uint u0)

;; Data Maps

;; Store creative work information
(define-map works
  { work-id: uint }
  {
    title: (string-ascii 100),
    creator: principal,
    creation-date: uint,
    total-revenue: uint,
    active: bool,
    metadata-uri: (string-ascii 256)
  }
)

;; Store ownership shares for each work
(define-map ownership-shares
  { work-id: uint, owner: principal }
  {
    share-percentage: uint,
    total-earned: uint,
    date-added: uint
  }
)

;; Store pending balances for withdrawal
(define-map pending-balances
  { owner: principal }
  { balance: uint }
)

;; Track all owners for a specific work
(define-map work-owner-list
  { work-id: uint, index: uint }
  { owner: principal }
)

;; Track number of owners per work
(define-map work-owner-count
  { work-id: uint }
  { count: uint }
)

;; Track royalty distribution history
(define-map distribution-history
  { work-id: uint, distribution-id: uint }
  {
    amount: uint,
    timestamp: uint,
    distributor: principal
  }
)

;; Track distribution counter per work
(define-map work-distribution-count
  { work-id: uint }
  { count: uint }
)

;; Private Functions

;; Calculate share amount based on percentage
(define-private (calculate-share (total-amount uint) (percentage uint))
  (/ (* total-amount percentage) u10000)
)

;; Validate that total shares equal 100%
(define-private (validate-total-shares (shares (list 20 uint)))
  (let ((total (fold + shares u0)))
    (is-eq total u10000)
  )
)

;; Add amount to pending balance
(define-private (add-to-balance (owner principal) (amount uint))
  (let (
    (current-balance (default-to { balance: u0 } 
      (map-get? pending-balances { owner: owner })))
    (new-balance (+ (get balance current-balance) amount))
  )
    (map-set pending-balances
      { owner: owner }
      { balance: new-balance }
    )
    (ok new-balance)
  )
)

;; Update owner's earned amount
(define-private (update-owner-earnings (work-id uint) (owner principal) (amount uint))
  (let (
    (ownership-data (unwrap! (map-get? ownership-shares { work-id: work-id, owner: owner })
      (err err-not-found)))
    (new-total (+ (get total-earned ownership-data) amount))
  )
    (map-set ownership-shares
      { work-id: work-id, owner: owner }
      (merge ownership-data { total-earned: new-total })
    )
    (ok true)
  )
)

;; Public Functions

;; Register a new creative work with ownership shares
(define-public (register-work 
  (title (string-ascii 100))
  (metadata-uri (string-ascii 256))
  (owners (list 20 principal))
  (shares (list 20 uint))
)
  (let (
    (new-work-id (+ (var-get work-counter) u1))
    (current-block stacks-block-height)
    (num-owners (len owners))
  )
    ;; Validate inputs
    (asserts! (is-eq (len owners) (len shares)) err-invalid-shares)
    (asserts! (> (len owners) u0) err-no-owners)
    (asserts! (validate-total-shares shares) err-invalid-percentage)
    
    ;; Create work entry
    (map-set works
      { work-id: new-work-id }
      {
        title: title,
        creator: tx-sender,
        creation-date: current-block,
        total-revenue: u0,
        active: true,
        metadata-uri: metadata-uri
      }
    )
    
    ;; Store ownership shares using fold
    (fold store-single-owner
      (list 
        {idx: u0, owner-data: {owner: (unwrap-panic (element-at owners u0)), share: (unwrap-panic (element-at shares u0))}}
        {idx: u1, owner-data: {owner: (default-to tx-sender (element-at owners u1)), share: (default-to u0 (element-at shares u1))}}
        {idx: u2, owner-data: {owner: (default-to tx-sender (element-at owners u2)), share: (default-to u0 (element-at shares u2))}}
        {idx: u3, owner-data: {owner: (default-to tx-sender (element-at owners u3)), share: (default-to u0 (element-at shares u3))}}
        {idx: u4, owner-data: {owner: (default-to tx-sender (element-at owners u4)), share: (default-to u0 (element-at shares u4))}}
        {idx: u5, owner-data: {owner: (default-to tx-sender (element-at owners u5)), share: (default-to u0 (element-at shares u5))}}
        {idx: u6, owner-data: {owner: (default-to tx-sender (element-at owners u6)), share: (default-to u0 (element-at shares u6))}}
        {idx: u7, owner-data: {owner: (default-to tx-sender (element-at owners u7)), share: (default-to u0 (element-at shares u7))}}
        {idx: u8, owner-data: {owner: (default-to tx-sender (element-at owners u8)), share: (default-to u0 (element-at shares u8))}}
        {idx: u9, owner-data: {owner: (default-to tx-sender (element-at owners u9)), share: (default-to u0 (element-at shares u9))}}
        {idx: u10, owner-data: {owner: (default-to tx-sender (element-at owners u10)), share: (default-to u0 (element-at shares u10))}}
        {idx: u11, owner-data: {owner: (default-to tx-sender (element-at owners u11)), share: (default-to u0 (element-at shares u11))}}
        {idx: u12, owner-data: {owner: (default-to tx-sender (element-at owners u12)), share: (default-to u0 (element-at shares u12))}}
        {idx: u13, owner-data: {owner: (default-to tx-sender (element-at owners u13)), share: (default-to u0 (element-at shares u13))}}
        {idx: u14, owner-data: {owner: (default-to tx-sender (element-at owners u14)), share: (default-to u0 (element-at shares u14))}}
        {idx: u15, owner-data: {owner: (default-to tx-sender (element-at owners u15)), share: (default-to u0 (element-at shares u15))}}
        {idx: u16, owner-data: {owner: (default-to tx-sender (element-at owners u16)), share: (default-to u0 (element-at shares u16))}}
        {idx: u17, owner-data: {owner: (default-to tx-sender (element-at owners u17)), share: (default-to u0 (element-at shares u17))}}
        {idx: u18, owner-data: {owner: (default-to tx-sender (element-at owners u18)), share: (default-to u0 (element-at shares u18))}}
        {idx: u19, owner-data: {owner: (default-to tx-sender (element-at owners u19)), share: (default-to u0 (element-at shares u19))}}
      )
      {work-id: new-work-id, num-owners: num-owners, block-height: current-block}
    )
    
    ;; Set owner count
    (map-set work-owner-count { work-id: new-work-id } { count: num-owners })
    
    ;; Update counters
    (var-set work-counter new-work-id)
    (var-set total-works-registered (+ (var-get total-works-registered) u1))
    
    (ok new-work-id)
  )
)

;; Helper for storing a single owner during registration
(define-private (store-single-owner 
  (item {idx: uint, owner-data: {owner: principal, share: uint}})
  (state {work-id: uint, num-owners: uint, block-height: uint})
)
  (let (
    (work-id (get work-id state))
    (idx (get idx item))
    (owner-data (get owner-data item))
    (owner (get owner owner-data))
    (share (get share owner-data))
    (current-block (get block-height state))
  )
    (if (and (< idx (get num-owners state)) (> share u0))
      (begin
        (map-set ownership-shares
          { work-id: work-id, owner: owner }
          {
            share-percentage: share,
            total-earned: u0,
            date-added: current-block
          }
        )
        (map-set work-owner-list
          { work-id: work-id, index: idx }
          { owner: owner }
        )
        state
      )
      state
    )
  )
)

;; Distribute royalty payment for a work
(define-public (distribute-royalty (work-id uint) (amount uint))
  (let (
    (work-data (unwrap! (map-get? works { work-id: work-id }) err-not-found))
    (owner-count-data (unwrap! (map-get? work-owner-count { work-id: work-id }) err-not-found))
    (num-owners (get count owner-count-data))
  )
    ;; Validate work is active and amount is positive
    (asserts! (get active work-data) err-unauthorized)
    (asserts! (> amount u0) err-invalid-amount)
    
    ;; Distribute to all owners using fold
    (fold process-single-distribution
      (list u0 u1 u2 u3 u4 u5 u6 u7 u8 u9 u10 u11 u12 u13 u14 u15 u16 u17 u18 u19)
      {work-id: work-id, amount: amount, max-index: num-owners, success: true}
    )
    
    ;; Update work revenue
    (map-set works
      { work-id: work-id }
      (merge work-data { total-revenue: (+ (get total-revenue work-data) amount) })
    )
    
    ;; Record distribution
    (let (
      (dist-count-data (default-to { count: u0 } 
        (map-get? work-distribution-count { work-id: work-id })))
      (new-dist-id (+ (get count dist-count-data) u1))
    )
      (map-set distribution-history
        { work-id: work-id, distribution-id: new-dist-id }
        {
          amount: amount,
          timestamp: stacks-block-height,
          distributor: tx-sender
        }
      )
      (map-set work-distribution-count
        { work-id: work-id }
        { count: new-dist-id }
      )
    )
    
    ;; Update global counter
    (var-set total-revenue-distributed (+ (var-get total-revenue-distributed) amount))
    
    (ok true)
  )
)

;; Helper to process distribution to a single owner
(define-private (process-single-distribution 
  (idx uint)
  (state {work-id: uint, amount: uint, max-index: uint, success: bool})
)
  (let (
    (work-id (get work-id state))
    (total-amount (get amount state))
  )
    (if (and (< idx (get max-index state)) (get success state))
      (match (map-get? work-owner-list { work-id: work-id, index: idx })
        owner-data
          (match (map-get? ownership-shares { work-id: work-id, owner: (get owner owner-data) })
            ownership
              (let (
                (owner (get owner owner-data))
                (share-amount (calculate-share total-amount (get share-percentage ownership)))
                (current-balance (default-to { balance: u0 } 
                  (map-get? pending-balances { owner: owner })))
                (new-balance (+ (get balance current-balance) share-amount))
                (new-earned (+ (get total-earned ownership) share-amount))
              )
                ;; Update balance
                (map-set pending-balances
                  { owner: owner }
                  { balance: new-balance }
                )
                ;; Update earnings
                (map-set ownership-shares
                  { work-id: work-id, owner: owner }
                  (merge ownership { total-earned: new-earned })
                )
                state
              )
            state
          )
        state
      )
      state
    )
  )
)

;; Withdraw pending balance
(define-public (withdraw-balance)
  (let (
    (balance-data (unwrap! (map-get? pending-balances { owner: tx-sender }) 
      err-insufficient-balance))
    (amount (get balance balance-data))
  )
    (asserts! (> amount u0) err-insufficient-balance)
    
    ;; Reset balance
    (map-set pending-balances
      { owner: tx-sender }
      { balance: u0 }
    )
    
    ;; Transfer STX (simulated - in production would use stx-transfer?)
    (ok amount)
  )
)

;; Update work status
(define-public (set-work-status (work-id uint) (active bool))
  (let (
    (work-data (unwrap! (map-get? works { work-id: work-id }) err-not-found))
  )
    (asserts! (is-eq tx-sender (get creator work-data)) err-unauthorized)
    
    (map-set works
      { work-id: work-id }
      (merge work-data { active: active })
    )
    (ok true)
  )
)

;; Transfer ownership share to another principal
(define-public (transfer-ownership-share (work-id uint) (new-owner principal))
  (let (
    (ownership-data (unwrap! (map-get? ownership-shares { work-id: work-id, owner: tx-sender })
      err-not-found))
  )
    ;; Remove from current owner
    (map-delete ownership-shares { work-id: work-id, owner: tx-sender })
    
    ;; Add to new owner
    (map-set ownership-shares
      { work-id: work-id, owner: new-owner }
      ownership-data
    )
    
    (ok true)
  )
)

;; Read-only Functions

;; Get work information
(define-read-only (get-work-info (work-id uint))
  (map-get? works { work-id: work-id })
)

;; Get ownership share information
(define-read-only (get-ownership-info (work-id uint) (owner principal))
  (map-get? ownership-shares { work-id: work-id, owner: owner })
)

;; Get pending balance for an owner
(define-read-only (get-pending-balance (owner principal))
  (default-to { balance: u0 } (map-get? pending-balances { owner: owner }))
)

;; Get work owner at specific index
(define-read-only (get-work-owner-at-index (work-id uint) (index uint))
  (map-get? work-owner-list { work-id: work-id, index: index })
)

;; Get total number of owners for a work
(define-read-only (get-work-owner-count (work-id uint))
  (default-to { count: u0 } (map-get? work-owner-count { work-id: work-id }))
)

;; Get distribution history entry
(define-read-only (get-distribution-history (work-id uint) (distribution-id uint))
  (map-get? distribution-history { work-id: work-id, distribution-id: distribution-id })
)

;; Get total works registered
(define-read-only (get-total-works)
  (var-get total-works-registered)
)

;; Get total revenue distributed
(define-read-only (get-total-revenue-distributed)
  (var-get total-revenue-distributed)
)

;; Get current work counter
(define-read-only (get-work-counter)
  (var-get work-counter)
)

;; title: royalty-splitter
;; version:
;; summary:
;; description:

;; traits
;;

;; token definitions
;;

;; constants
;;

;; data vars
;;

;; data maps
;;

;; public functions
;;

;; read only functions
;;

;; private functions
;;

