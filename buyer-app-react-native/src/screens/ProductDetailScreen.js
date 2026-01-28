import React from 'react';
import { View, Text, StyleSheet, ScrollView } from 'react-native';

export default function ProductDetailScreen({ route }) {
  const { product } = route.params;

  return (
    <ScrollView style={styles.container} contentContainerStyle={styles.content}>
      <View style={styles.card}>
        <Text style={styles.name}>{product.name}</Text>
        <Text style={styles.sku}>SKU: {product.sku}</Text>
        <View style={styles.divider} />
        <View style={styles.row}>
          <Text style={styles.label}>Category</Text>
          <Text style={styles.value}>{product.category}</Text>
        </View>
        <View style={styles.row}>
          <Text style={styles.label}>Unit price</Text>
          <Text style={styles.value}>${product.price.toFixed(2)}</Text>
        </View>
        <View style={styles.row}>
          <Text style={styles.label}>Minimum order</Text>
          <Text style={styles.value}>{product.minOrder} units</Text>
        </View>
      </View>
    </ScrollView>
  );
}

const styles = StyleSheet.create({
  container: { flex: 1, backgroundColor: '#f7fafc' },
  content: { padding: 16, paddingBottom: 32 },
  card: {
    backgroundColor: '#fff',
    borderRadius: 12,
    padding: 20,
    borderWidth: 1,
    borderColor: '#e2e8f0',
  },
  name: { fontSize: 22, fontWeight: '700', color: '#1a365d' },
  sku: { fontSize: 14, color: '#718096', marginTop: 6 },
  divider: { height: 1, backgroundColor: '#e2e8f0', marginVertical: 16 },
  row: { flexDirection: 'row', justifyContent: 'space-between', marginBottom: 12 },
  label: { fontSize: 15, color: '#718096' },
  value: { fontSize: 15, fontWeight: '600', color: '#2d3748' },
});
