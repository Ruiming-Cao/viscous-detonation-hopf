import Round2uBatch2624Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2624G144 : Budget r2624Packed 2624 r2624Den 2304 16 1 := by decide +kernel
private theorem r2624G145 : Budget r2624Packed 2624 r2624Den 2320 16 1 := by decide +kernel
private theorem r2624G146 : Budget r2624Packed 2624 r2624Den 2336 16 1 := by decide +kernel
private theorem r2624G147 : Budget r2624Packed 2624 r2624Den 2352 16 1 := by decide +kernel
private theorem r2624G148 : Budget r2624Packed 2624 r2624Den 2368 16 1 := by decide +kernel
private theorem r2624G149 : Budget r2624Packed 2624 r2624Den 2384 16 28 := by decide +kernel
private theorem r2624G150 : Budget r2624Packed 2624 r2624Den 2400 16 16 := by decide +kernel
private theorem r2624G151 : Budget r2624Packed 2624 r2624Den 2416 16 8 := by decide +kernel
private theorem r2624G152 : Budget r2624Packed 2624 r2624Den 2432 16 12 := by decide +kernel
private theorem r2624G153 : Budget r2624Packed 2624 r2624Den 2448 16 9 := by decide +kernel
private theorem r2624G154 : Budget r2624Packed 2624 r2624Den 2464 16 6 := by decide +kernel
private theorem r2624G155 : Budget r2624Packed 2624 r2624Den 2480 16 6 := by decide +kernel
private theorem r2624G156 : Budget r2624Packed 2624 r2624Den 2496 16 11 := by decide +kernel
private theorem r2624G157 : Budget r2624Packed 2624 r2624Den 2512 16 6 := by decide +kernel
private theorem r2624G158 : Budget r2624Packed 2624 r2624Den 2528 16 9 := by decide +kernel
private theorem r2624G159 : Budget r2624Packed 2624 r2624Den 2544 16 12 := by decide +kernel
private theorem r2624G160 : Budget r2624Packed 2624 r2624Den 2560 16 23 := by decide +kernel
private theorem r2624G161 : Budget r2624Packed 2624 r2624Den 2576 16 12 := by decide +kernel
private theorem r2624G162 : Budget r2624Packed 2624 r2624Den 2592 16 21 := by decide +kernel
private theorem r2624G163 : Budget r2624Packed 2624 r2624Den 2608 16 16 := by decide +kernel
private theorem r2624G164 : Budget r2624Packed 2624 r2624Den 2624 16 33 := by decide +kernel
private theorem r2624G165 : Budget r2624Packed 2624 r2624Den 2640 16 57 := by decide +kernel
private theorem r2624G166 : Budget r2624Packed 2624 r2624Den 2656 16 78 := by decide +kernel
private theorem r2624G167 : Budget r2624Packed 2624 r2624Den 2672 16 61 := by decide +kernel
private theorem r2624G168 : Budget r2624Packed 2624 r2624Den 2688 16 2 := by decide +kernel
private theorem r2624G169 : Budget r2624Packed 2624 r2624Den 2704 4 0 := by decide +kernel
private theorem r2624S2304N32 : Budget r2624Packed 2624 r2624Den 2304 32 2 := @join r2624Packed 2624 r2624Den 2304 16 16 1 1 r2624G144 r2624G145
private theorem r2624S2336N32 : Budget r2624Packed 2624 r2624Den 2336 32 2 := @join r2624Packed 2624 r2624Den 2336 16 16 1 1 r2624G146 r2624G147
private theorem r2624S2368N32 : Budget r2624Packed 2624 r2624Den 2368 32 29 := @join r2624Packed 2624 r2624Den 2368 16 16 1 28 r2624G148 r2624G149
private theorem r2624S2400N32 : Budget r2624Packed 2624 r2624Den 2400 32 24 := @join r2624Packed 2624 r2624Den 2400 16 16 16 8 r2624G150 r2624G151
private theorem r2624S2432N32 : Budget r2624Packed 2624 r2624Den 2432 32 21 := @join r2624Packed 2624 r2624Den 2432 16 16 12 9 r2624G152 r2624G153
private theorem r2624S2464N32 : Budget r2624Packed 2624 r2624Den 2464 32 12 := @join r2624Packed 2624 r2624Den 2464 16 16 6 6 r2624G154 r2624G155
private theorem r2624S2496N32 : Budget r2624Packed 2624 r2624Den 2496 32 17 := @join r2624Packed 2624 r2624Den 2496 16 16 11 6 r2624G156 r2624G157
private theorem r2624S2528N32 : Budget r2624Packed 2624 r2624Den 2528 32 21 := @join r2624Packed 2624 r2624Den 2528 16 16 9 12 r2624G158 r2624G159
private theorem r2624S2560N32 : Budget r2624Packed 2624 r2624Den 2560 32 35 := @join r2624Packed 2624 r2624Den 2560 16 16 23 12 r2624G160 r2624G161
private theorem r2624S2592N32 : Budget r2624Packed 2624 r2624Den 2592 32 37 := @join r2624Packed 2624 r2624Den 2592 16 16 21 16 r2624G162 r2624G163
private theorem r2624S2624N32 : Budget r2624Packed 2624 r2624Den 2624 32 90 := @join r2624Packed 2624 r2624Den 2624 16 16 33 57 r2624G164 r2624G165
private theorem r2624S2656N32 : Budget r2624Packed 2624 r2624Den 2656 32 139 := @join r2624Packed 2624 r2624Den 2656 16 16 78 61 r2624G166 r2624G167
private theorem r2624S2688N20 : Budget r2624Packed 2624 r2624Den 2688 20 2 := @join r2624Packed 2624 r2624Den 2688 16 4 2 0 r2624G168 r2624G169
private theorem r2624S2304N64 : Budget r2624Packed 2624 r2624Den 2304 64 4 := @join r2624Packed 2624 r2624Den 2304 32 32 2 2 r2624S2304N32 r2624S2336N32
private theorem r2624S2368N64 : Budget r2624Packed 2624 r2624Den 2368 64 53 := @join r2624Packed 2624 r2624Den 2368 32 32 29 24 r2624S2368N32 r2624S2400N32
private theorem r2624S2432N64 : Budget r2624Packed 2624 r2624Den 2432 64 33 := @join r2624Packed 2624 r2624Den 2432 32 32 21 12 r2624S2432N32 r2624S2464N32
private theorem r2624S2496N64 : Budget r2624Packed 2624 r2624Den 2496 64 38 := @join r2624Packed 2624 r2624Den 2496 32 32 17 21 r2624S2496N32 r2624S2528N32
private theorem r2624S2560N64 : Budget r2624Packed 2624 r2624Den 2560 64 72 := @join r2624Packed 2624 r2624Den 2560 32 32 35 37 r2624S2560N32 r2624S2592N32
private theorem r2624S2624N64 : Budget r2624Packed 2624 r2624Den 2624 64 229 := @join r2624Packed 2624 r2624Den 2624 32 32 90 139 r2624S2624N32 r2624S2656N32
private theorem r2624S2304N128 : Budget r2624Packed 2624 r2624Den 2304 128 57 := @join r2624Packed 2624 r2624Den 2304 64 64 4 53 r2624S2304N64 r2624S2368N64
private theorem r2624S2432N128 : Budget r2624Packed 2624 r2624Den 2432 128 71 := @join r2624Packed 2624 r2624Den 2432 64 64 33 38 r2624S2432N64 r2624S2496N64
private theorem r2624S2560N128 : Budget r2624Packed 2624 r2624Den 2560 128 301 := @join r2624Packed 2624 r2624Den 2560 64 64 72 229 r2624S2560N64 r2624S2624N64
private theorem r2624S2304N256 : Budget r2624Packed 2624 r2624Den 2304 256 128 := @join r2624Packed 2624 r2624Den 2304 128 128 57 71 r2624S2304N128 r2624S2432N128
private theorem r2624S2560N148 : Budget r2624Packed 2624 r2624Den 2560 148 303 := @join r2624Packed 2624 r2624Den 2560 128 20 301 2 r2624S2560N128 r2624S2688N20
private theorem r2624S2304N404 : Budget r2624Packed 2624 r2624Den 2304 404 431 := @join r2624Packed 2624 r2624Den 2304 256 148 128 303 r2624S2304N256 r2624S2560N148
theorem r2624Part3 : Budget r2624Packed 2624 r2624Den 2304 404 431 := r2624S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
