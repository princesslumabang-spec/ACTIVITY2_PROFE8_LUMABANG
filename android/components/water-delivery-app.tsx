"use client"

import { useState } from "react"
import { Button } from "@/components/ui/button"
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from "@/components/ui/card"
import { Badge } from "@/components/ui/badge"
import { Home, Droplets, ShoppingCart, User, Receipt, Plus, Minus } from "lucide-react"

interface Product {
  id: number
  name: string
  price: number
  description: string
  image: string
}

interface CartItem extends Product {
  quantity: number
}

const products: Product[] = [
  {
    id: 1,
    name: "5 Gallon Water Bottle",
    price: 8.99,
    description: "Pure spring water in 5-gallon bottles",
    image: "/5-gallon-water-bottle.jpg",
  },
  {
    id: 2,
    name: "1 Gallon Water Bottle",
    price: 2.99,
    description: "Convenient 1-gallon bottles",
    image: "/1-gallon-water-bottle.jpg",
  },
  {
    id: 3,
    name: "Water Dispenser",
    price: 89.99,
    description: "Hot & cold water dispenser",
    image: "/modern-water-dispenser.png",
  },
  {
    id: 4,
    name: "Water Cooler",
    price: 129.99,
    description: "Premium water cooling system",
    image: "/office-water-cooler.png",
  },
]

export function WaterDeliveryApp() {
  const [activeTab, setActiveTab] = useState("home")
  const [cart, setCart] = useState<CartItem[]>([])

  const addToCart = (product: Product) => {
    setCart((prev) => {
      const existing = prev.find((item) => item.id === product.id)
      if (existing) {
        return prev.map((item) => (item.id === product.id ? { ...item, quantity: item.quantity + 1 } : item))
      }
      return [...prev, { ...product, quantity: 1 }]
    })
  }

  const updateQuantity = (id: number, change: number) => {
    setCart((prev) => {
      return prev
        .map((item) => {
          if (item.id === id) {
            const newQuantity = item.quantity + change
            return newQuantity > 0 ? { ...item, quantity: newQuantity } : item
          }
          return item
        })
        .filter((item) => item.quantity > 0)
    })
  }

  const getTotalItems = () => cart.reduce((sum, item) => sum + item.quantity, 0)
  const getTotalPrice = () => cart.reduce((sum, item) => sum + item.price * item.quantity, 0)

  const renderHome = () => (
    <div className="space-y-6">
      <div className="text-center space-y-2">
        <h1 className="text-3xl font-bold text-primary">Welcome to AquaFlow</h1>
        <p className="text-muted-foreground">Pure water delivered to your door</p>
      </div>

      <Card>
        <CardHeader className="text-center">
          <Droplets className="w-12 h-12 mx-auto text-primary mb-2" />
          <CardTitle>Quick Order</CardTitle>
          <CardDescription>Place your regular order with one click</CardDescription>
        </CardHeader>
        <CardContent className="text-center">
          <Button size="lg" className="w-full">
            Regular Order
          </Button>
        </CardContent>
      </Card>

      <div>
        <h2 className="text-xl font-semibold mb-4">Popular Products</h2>
        <div className="grid grid-cols-2 gap-4">
          {products.slice(0, 2).map((product) => (
            <Card key={product.id} className="text-center">
              <CardContent className="p-4">
                <img
                  src={product.image || "/placeholder.svg"}
                  alt={product.name}
                  className="w-16 h-16 mx-auto mb-2 rounded"
                />
                <h3 className="font-medium text-sm">{product.name}</h3>
                <p className="text-primary font-bold">${product.price}</p>
              </CardContent>
            </Card>
          ))}
        </div>
      </div>
    </div>
  )

  const renderProducts = () => (
    <div className="space-y-4">
      <h1 className="text-2xl font-bold">Products</h1>
      <div className="grid grid-cols-1 md:grid-cols-2 gap-4">
        {products.map((product) => (
          <Card key={product.id}>
            <CardContent className="p-4">
              <img
                src={product.image || "/placeholder.svg"}
                alt={product.name}
                className="w-full h-32 object-cover rounded mb-3"
              />
              <h3 className="font-semibold">{product.name}</h3>
              <p className="text-sm text-muted-foreground mb-2">{product.description}</p>
              <div className="flex justify-between items-center">
                <span className="text-lg font-bold text-primary">${product.price}</span>
                <Button onClick={() => addToCart(product)} size="sm">
                  Add to Cart
                </Button>
              </div>
            </CardContent>
          </Card>
        ))}
      </div>
    </div>
  )

  const renderCart = () => (
    <div className="space-y-4">
      <h1 className="text-2xl font-bold">Shopping Cart</h1>
      {cart.length === 0 ? (
        <div className="text-center py-8">
          <ShoppingCart className="w-16 h-16 mx-auto text-muted-foreground mb-4" />
          <p className="text-muted-foreground">Your cart is empty</p>
          <Button onClick={() => setActiveTab("products")} className="mt-4">
            Browse Products
          </Button>
        </div>
      ) : (
        <>
          <div className="space-y-3">
            {cart.map((item) => (
              <Card key={item.id}>
                <CardContent className="p-4">
                  <div className="flex justify-between items-center">
                    <div>
                      <h3 className="font-medium">{item.name}</h3>
                      <p className="text-sm text-muted-foreground">${item.price} each</p>
                    </div>
                    <div className="flex items-center gap-2">
                      <Button size="sm" variant="outline" onClick={() => updateQuantity(item.id, -1)}>
                        <Minus className="w-4 h-4" />
                      </Button>
                      <span className="w-8 text-center">{item.quantity}</span>
                      <Button size="sm" variant="outline" onClick={() => updateQuantity(item.id, 1)}>
                        <Plus className="w-4 h-4" />
                      </Button>
                    </div>
                  </div>
                </CardContent>
              </Card>
            ))}
          </div>
          <Card>
            <CardContent className="p-4">
              <div className="flex justify-between items-center text-lg font-bold">
                <span>Total: ${getTotalPrice().toFixed(2)}</span>
                <Button size="lg">Checkout</Button>
              </div>
            </CardContent>
          </Card>
        </>
      )}
    </div>
  )

  const renderOrders = () => (
    <div className="space-y-4">
      <h1 className="text-2xl font-bold">My Orders</h1>
      <div className="space-y-3">
        {[
          {
            id: "001",
            status: "Delivered",
            items: "3 x 5 Gallon Water Bottles",
            total: "$26.97",
            date: "Today, 2:30 PM",
          },
          {
            id: "002",
            status: "Processing",
            items: "1 x Water Dispenser",
            total: "$89.99",
            date: "Yesterday, 4:15 PM",
          },
          {
            id: "003",
            status: "Delivered",
            items: "6 x 1 Gallon Water Bottles",
            total: "$17.94",
            date: "Dec 18, 2023",
          },
        ].map((order) => (
          <Card key={order.id}>
            <CardContent className="p-4">
              <div className="flex justify-between items-start mb-2">
                <h3 className="font-semibold">Order #{order.id}</h3>
                <Badge variant={order.status === "Delivered" ? "default" : "secondary"}>{order.status}</Badge>
              </div>
              <p className="text-sm text-muted-foreground mb-2">{order.items}</p>
              <div className="flex justify-between items-center">
                <span className="text-xs text-muted-foreground">{order.date}</span>
                <span className="font-bold text-primary">{order.total}</span>
              </div>
            </CardContent>
          </Card>
        ))}
      </div>
    </div>
  )

  const renderProfile = () => (
    <div className="space-y-6">
      <div className="text-center space-y-4">
        <div className="w-20 h-20 bg-primary/10 rounded-full flex items-center justify-center mx-auto">
          <User className="w-10 h-10 text-primary" />
        </div>
        <div>
          <h1 className="text-2xl font-bold">John Doe</h1>
          <p className="text-muted-foreground">john.doe@email.com</p>
        </div>
      </div>

      <div className="space-y-3">
        <Card>
          <CardContent className="p-4">
            <h3 className="font-semibold mb-2">Delivery Address</h3>
            <p className="text-sm text-muted-foreground">123 Main St, City, State</p>
          </CardContent>
        </Card>

        <Card>
          <CardContent className="p-4">
            <h3 className="font-semibold mb-2">Payment Methods</h3>
            <p className="text-sm text-muted-foreground">Manage your payment options</p>
          </CardContent>
        </Card>

        <Card>
          <CardContent className="p-4">
            <h3 className="font-semibold mb-2">Notifications</h3>
            <p className="text-sm text-muted-foreground">Manage notification preferences</p>
          </CardContent>
        </Card>
      </div>

      <Button variant="destructive" className="w-full">
        Logout
      </Button>
    </div>
  )

  const renderContent = () => {
    switch (activeTab) {
      case "home":
        return renderHome()
      case "products":
        return renderProducts()
      case "cart":
        return renderCart()
      case "orders":
        return renderOrders()
      case "profile":
        return renderProfile()
      default:
        return renderHome()
    }
  }

  return (
    <div className="min-h-screen bg-background">
      <div className="max-w-md mx-auto bg-background">
        {/* Content */}
        <div className="p-4 pb-20">{renderContent()}</div>

        {/* Bottom Navigation */}
        <div className="fixed bottom-0 left-1/2 transform -translate-x-1/2 w-full max-w-md bg-background border-t">
          <div className="flex justify-around py-2">
            {[
              { id: "home", icon: Home, label: "Home" },
              { id: "products", icon: Droplets, label: "Products" },
              { id: "cart", icon: ShoppingCart, label: "Cart" },
              { id: "orders", icon: Receipt, label: "Orders" },
              { id: "profile", icon: User, label: "Profile" },
            ].map(({ id, icon: Icon, label }) => (
              <button
                key={id}
                onClick={() => setActiveTab(id)}
                className={`flex flex-col items-center py-2 px-3 rounded-lg transition-colors relative ${
                  activeTab === id ? "text-primary bg-primary/10" : "text-muted-foreground hover:text-foreground"
                }`}
              >
                <Icon className="w-5 h-5 mb-1" />
                <span className="text-xs">{label}</span>
                {id === "cart" && getTotalItems() > 0 && (
                  <Badge className="absolute -top-1 -right-1 w-5 h-5 text-xs p-0 flex items-center justify-center">
                    {getTotalItems()}
                  </Badge>
                )}
              </button>
            ))}
          </div>
        </div>
      </div>
    </div>
  )
}
