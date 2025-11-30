import 'bootstrap/dist/css/bootstrap.min.css';
import type { Metadata } from "next";
import Navbar from '@/components/Navbar';
import { Toaster } from 'react-hot-toast';
import { AppProvider } from '@/context/AppProvidere';

export const metadata: Metadata = {
  title: "My Next App",
  description: "CRUD Based Next js  App with Laaravel",
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en">
      <body>
        <AppProvider>
       <Toaster/>
        <Navbar />
        {children}

        </AppProvider>
       
      </body>
    </html>
  );
}
