import Round2uBatch2633Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2633G144 : Budget r2633Packed 2633 r2633Den 2304 16 1 := by decide +kernel
private theorem r2633G145 : Budget r2633Packed 2633 r2633Den 2320 16 1 := by decide +kernel
private theorem r2633G146 : Budget r2633Packed 2633 r2633Den 2336 16 1 := by decide +kernel
private theorem r2633G147 : Budget r2633Packed 2633 r2633Den 2352 16 1 := by decide +kernel
private theorem r2633G148 : Budget r2633Packed 2633 r2633Den 2368 16 2 := by decide +kernel
private theorem r2633G149 : Budget r2633Packed 2633 r2633Den 2384 16 47 := by decide +kernel
private theorem r2633G150 : Budget r2633Packed 2633 r2633Den 2400 16 32 := by decide +kernel
private theorem r2633G151 : Budget r2633Packed 2633 r2633Den 2416 16 33 := by decide +kernel
private theorem r2633G152 : Budget r2633Packed 2633 r2633Den 2432 16 24 := by decide +kernel
private theorem r2633G153 : Budget r2633Packed 2633 r2633Den 2448 16 25 := by decide +kernel
private theorem r2633G154 : Budget r2633Packed 2633 r2633Den 2464 16 12 := by decide +kernel
private theorem r2633G155 : Budget r2633Packed 2633 r2633Den 2480 16 17 := by decide +kernel
private theorem r2633G156 : Budget r2633Packed 2633 r2633Den 2496 16 20 := by decide +kernel
private theorem r2633G157 : Budget r2633Packed 2633 r2633Den 2512 16 40 := by decide +kernel
private theorem r2633G158 : Budget r2633Packed 2633 r2633Den 2528 16 23 := by decide +kernel
private theorem r2633G159 : Budget r2633Packed 2633 r2633Den 2544 16 65 := by decide +kernel
private theorem r2633G160 : Budget r2633Packed 2633 r2633Den 2560 16 55 := by decide +kernel
private theorem r2633G161 : Budget r2633Packed 2633 r2633Den 2576 16 90 := by decide +kernel
private theorem r2633G162 : Budget r2633Packed 2633 r2633Den 2592 16 101 := by decide +kernel
private theorem r2633G163 : Budget r2633Packed 2633 r2633Den 2608 16 86 := by decide +kernel
private theorem r2633G164 : Budget r2633Packed 2633 r2633Den 2624 16 86 := by decide +kernel
private theorem r2633G165 : Budget r2633Packed 2633 r2633Den 2640 16 126 := by decide +kernel
private theorem r2633G166 : Budget r2633Packed 2633 r2633Den 2656 16 213 := by decide +kernel
private theorem r2633G167 : Budget r2633Packed 2633 r2633Den 2672 16 159 := by decide +kernel
private theorem r2633G168 : Budget r2633Packed 2633 r2633Den 2688 16 5 := by decide +kernel
private theorem r2633G169 : Budget r2633Packed 2633 r2633Den 2704 4 0 := by decide +kernel
private theorem r2633S2304N32 : Budget r2633Packed 2633 r2633Den 2304 32 2 := @join r2633Packed 2633 r2633Den 2304 16 16 1 1 r2633G144 r2633G145
private theorem r2633S2336N32 : Budget r2633Packed 2633 r2633Den 2336 32 2 := @join r2633Packed 2633 r2633Den 2336 16 16 1 1 r2633G146 r2633G147
private theorem r2633S2368N32 : Budget r2633Packed 2633 r2633Den 2368 32 49 := @join r2633Packed 2633 r2633Den 2368 16 16 2 47 r2633G148 r2633G149
private theorem r2633S2400N32 : Budget r2633Packed 2633 r2633Den 2400 32 65 := @join r2633Packed 2633 r2633Den 2400 16 16 32 33 r2633G150 r2633G151
private theorem r2633S2432N32 : Budget r2633Packed 2633 r2633Den 2432 32 49 := @join r2633Packed 2633 r2633Den 2432 16 16 24 25 r2633G152 r2633G153
private theorem r2633S2464N32 : Budget r2633Packed 2633 r2633Den 2464 32 29 := @join r2633Packed 2633 r2633Den 2464 16 16 12 17 r2633G154 r2633G155
private theorem r2633S2496N32 : Budget r2633Packed 2633 r2633Den 2496 32 60 := @join r2633Packed 2633 r2633Den 2496 16 16 20 40 r2633G156 r2633G157
private theorem r2633S2528N32 : Budget r2633Packed 2633 r2633Den 2528 32 88 := @join r2633Packed 2633 r2633Den 2528 16 16 23 65 r2633G158 r2633G159
private theorem r2633S2560N32 : Budget r2633Packed 2633 r2633Den 2560 32 145 := @join r2633Packed 2633 r2633Den 2560 16 16 55 90 r2633G160 r2633G161
private theorem r2633S2592N32 : Budget r2633Packed 2633 r2633Den 2592 32 187 := @join r2633Packed 2633 r2633Den 2592 16 16 101 86 r2633G162 r2633G163
private theorem r2633S2624N32 : Budget r2633Packed 2633 r2633Den 2624 32 212 := @join r2633Packed 2633 r2633Den 2624 16 16 86 126 r2633G164 r2633G165
private theorem r2633S2656N32 : Budget r2633Packed 2633 r2633Den 2656 32 372 := @join r2633Packed 2633 r2633Den 2656 16 16 213 159 r2633G166 r2633G167
private theorem r2633S2688N20 : Budget r2633Packed 2633 r2633Den 2688 20 5 := @join r2633Packed 2633 r2633Den 2688 16 4 5 0 r2633G168 r2633G169
private theorem r2633S2304N64 : Budget r2633Packed 2633 r2633Den 2304 64 4 := @join r2633Packed 2633 r2633Den 2304 32 32 2 2 r2633S2304N32 r2633S2336N32
private theorem r2633S2368N64 : Budget r2633Packed 2633 r2633Den 2368 64 114 := @join r2633Packed 2633 r2633Den 2368 32 32 49 65 r2633S2368N32 r2633S2400N32
private theorem r2633S2432N64 : Budget r2633Packed 2633 r2633Den 2432 64 78 := @join r2633Packed 2633 r2633Den 2432 32 32 49 29 r2633S2432N32 r2633S2464N32
private theorem r2633S2496N64 : Budget r2633Packed 2633 r2633Den 2496 64 148 := @join r2633Packed 2633 r2633Den 2496 32 32 60 88 r2633S2496N32 r2633S2528N32
private theorem r2633S2560N64 : Budget r2633Packed 2633 r2633Den 2560 64 332 := @join r2633Packed 2633 r2633Den 2560 32 32 145 187 r2633S2560N32 r2633S2592N32
private theorem r2633S2624N64 : Budget r2633Packed 2633 r2633Den 2624 64 584 := @join r2633Packed 2633 r2633Den 2624 32 32 212 372 r2633S2624N32 r2633S2656N32
private theorem r2633S2304N128 : Budget r2633Packed 2633 r2633Den 2304 128 118 := @join r2633Packed 2633 r2633Den 2304 64 64 4 114 r2633S2304N64 r2633S2368N64
private theorem r2633S2432N128 : Budget r2633Packed 2633 r2633Den 2432 128 226 := @join r2633Packed 2633 r2633Den 2432 64 64 78 148 r2633S2432N64 r2633S2496N64
private theorem r2633S2560N128 : Budget r2633Packed 2633 r2633Den 2560 128 916 := @join r2633Packed 2633 r2633Den 2560 64 64 332 584 r2633S2560N64 r2633S2624N64
private theorem r2633S2304N256 : Budget r2633Packed 2633 r2633Den 2304 256 344 := @join r2633Packed 2633 r2633Den 2304 128 128 118 226 r2633S2304N128 r2633S2432N128
private theorem r2633S2560N148 : Budget r2633Packed 2633 r2633Den 2560 148 921 := @join r2633Packed 2633 r2633Den 2560 128 20 916 5 r2633S2560N128 r2633S2688N20
private theorem r2633S2304N404 : Budget r2633Packed 2633 r2633Den 2304 404 1265 := @join r2633Packed 2633 r2633Den 2304 256 148 344 921 r2633S2304N256 r2633S2560N148
theorem r2633Part3 : Budget r2633Packed 2633 r2633Den 2304 404 1265 := r2633S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
