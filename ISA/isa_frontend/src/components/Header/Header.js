import Link from "next/link";

export default function Header() {
    return (
        <header>
            <div className="d-flex flex-column flex-md-row align-items-center pb-3 mb-4 border-bottom">
                <Link href="/" className="d-flex align-items-center text-dark text-decoration-none">
                    <svg xmlns="http://www.w3.org/2000/svg" width="40" height="32" className="me-2" viewBox="0 0 118 94"
                         role="img">
                        <title>Bootstrap</title>
                        <path fillRule="evenodd" clipRule="evenodd"
                              d="M24.509 0c-6.733 0-11.715 5.893-11.492 12.284.214 6.14-.064 14.092-2.066 20.577C8.943 39.365 5.547 43.485 0 44.014v5.972c5.547.529 8.943 4.649 10.951 11.153 2.002 6.485 2.28 14.437 2.066 20.577C12.794 88.106 17.776 94 24.51 94H93.5c6.733 0 11.714-5.893 11.491-12.284-.214-6.14.064-14.092 2.066-20.577 2.009-6.504 5.396-10.624 10.943-11.153v-5.972c-5.547-.529-8.934-4.649-10.943-11.153-2.002-6.484-2.28-14.437-2.066-20.577C105.214 5.894 100.233 0 93.5 0H24.508z"
                              fill="currentColor"></path>
                    </svg>
                    <span className="fs-4">ISA Template</span>
                </Link>

                <nav className="d-inline-flex mt-2 mt-md-0 ms-md-auto">
                    <Link href="/user/list" className="me-3 py-2 text-dark text-decoration-none">
                        Users
                    </Link>

                    <Link href="/user/create" className="me-3 py-2 text-dark text-decoration-none">
                        Create User
                    </Link>

                    <Link href="/category/list" className="me-3 py-2 text-dark text-decoration-none">
                        Categories
                    </Link>

                    <Link href="/restaurant/list" className="me-3 py-2 text-dark text-decoration-none">
                        Restaurants
                    </Link>
                </nav>
            </div>
        </header>
    );
}