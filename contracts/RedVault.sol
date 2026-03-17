// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title RedVault
 * @author RedVault Team
 * @notice A decentralized platform for tracking ownership and borrowing history of books.
 * @dev This contract uses NatSpec for documentation and follows professional Solidity patterns.
 */
contract RedVault {

    struct Book {
        uint256 id;
        string title;
        string author;
        address owner;
        address currentBorrower;
        bool isAvailable;
        uint256 totalBorrows;
    }

    /// @notice Mapping from book ID to Book details.
    mapping(uint256 => Book) public books;
    
    /// @notice Array of all registered book IDs.
    uint256[] public bookIds;

    /// @notice Emitted when a new book is registered.
    event BookRegistered(uint256 indexed bookId, string title, address indexed owner);
    
    /// @notice Emitted when a book is borrowed.
    event BookBorrowed(uint256 indexed bookId, address indexed borrower);
    
    /// @notice Emitted when a book is returned.
    event BookReturned(uint256 indexed bookId, address indexed borrower);

    /**
     * @notice Registers a new book in the vault.
     * @param _id Unique identifier for the book.
     * @param _title Title of the book.
     * @param _author Author of the book.
     */
    function registerBook(uint256 _id, string memory _title, string memory _author) external {
        require(books[_id].id == 0, "RedVault: Book already registered");
        require(bytes(_title).length > 0, "RedVault: Title cannot be empty");

        books[_id] = Book({
            id: _id,
            title: _title,
            author: _author,
            owner: msg.sender,
            currentBorrower: address(0),
            isAvailable: true,
            totalBorrows: 0
        });

        bookIds.push(_id);

        emit BookRegistered(_id, _title, msg.sender);
    }

    /**
     * @notice Borrows a book if it is available.
     * @param _id The ID of the book to borrow.
     */
    function borrowBook(uint256 _id) external {
        Book storage book = books[_id];
        require(book.id != 0, "RedVault: Book not found");
        require(book.isAvailable, "RedVault: Book currently borrowed");
        require(msg.sender != book.owner, "RedVault: Owner cannot borrow own book");

        book.currentBorrower = msg.sender;
        book.isAvailable = false;
        book.totalBorrows++;

        emit BookBorrowed(_id, msg.sender);
    }

    /**
     * @notice Returns a borrowed book, making it available again.
     * @param _id The ID of the book to return.
     */
    function returnBook(uint256 _id) external {
        Book storage book = books[_id];
        require(book.id != 0, "RedVault: Book not found");
        require(book.currentBorrower == msg.sender, "RedVault: Only current borrower can return");

        book.currentBorrower = address(0);
        book.isAvailable = true;

        emit BookReturned(_id, msg.sender);
    }

    /**
     * @notice Retrieves the total number of registered books.
     * @return The count of books.
     */
    function getBookCount() external view returns (uint256) {
        return bookIds.length;
    }

    /**
     * @notice Checks if a book exists.
     * @param _id The book ID.
     * @return True if the book exists, false otherwise.
     */
    function bookExists(uint256 _id) public view returns (bool) {
        return books[_id].id != 0;
    }
}
