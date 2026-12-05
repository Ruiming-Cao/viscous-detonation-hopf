import Round2uBatch2515Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2515G144 : Budget r2515Packed 2515 r2515Den 2304 16 1 := by decide +kernel
private theorem r2515G145 : Budget r2515Packed 2515 r2515Den 2320 16 1 := by decide +kernel
private theorem r2515G146 : Budget r2515Packed 2515 r2515Den 2336 16 1 := by decide +kernel
private theorem r2515G147 : Budget r2515Packed 2515 r2515Den 2352 16 1 := by decide +kernel
private theorem r2515G148 : Budget r2515Packed 2515 r2515Den 2368 16 2 := by decide +kernel
private theorem r2515G149 : Budget r2515Packed 2515 r2515Den 2384 16 46 := by decide +kernel
private theorem r2515G150 : Budget r2515Packed 2515 r2515Den 2400 16 43 := by decide +kernel
private theorem r2515G151 : Budget r2515Packed 2515 r2515Den 2416 16 27 := by decide +kernel
private theorem r2515G152 : Budget r2515Packed 2515 r2515Den 2432 16 15 := by decide +kernel
private theorem r2515G153 : Budget r2515Packed 2515 r2515Den 2448 16 30 := by decide +kernel
private theorem r2515G154 : Budget r2515Packed 2515 r2515Den 2464 16 21 := by decide +kernel
private theorem r2515G155 : Budget r2515Packed 2515 r2515Den 2480 16 36 := by decide +kernel
private theorem r2515G156 : Budget r2515Packed 2515 r2515Den 2496 16 121 := by decide +kernel
private theorem r2515G157 : Budget r2515Packed 2515 r2515Den 2512 16 36 := by decide +kernel
private theorem r2515G158 : Budget r2515Packed 2515 r2515Den 2528 16 32 := by decide +kernel
private theorem r2515G159 : Budget r2515Packed 2515 r2515Den 2544 16 22 := by decide +kernel
private theorem r2515G160 : Budget r2515Packed 2515 r2515Den 2560 16 39 := by decide +kernel
private theorem r2515G161 : Budget r2515Packed 2515 r2515Den 2576 16 67 := by decide +kernel
private theorem r2515G162 : Budget r2515Packed 2515 r2515Den 2592 16 101 := by decide +kernel
private theorem r2515G163 : Budget r2515Packed 2515 r2515Den 2608 16 67 := by decide +kernel
private theorem r2515G164 : Budget r2515Packed 2515 r2515Den 2624 16 92 := by decide +kernel
private theorem r2515G165 : Budget r2515Packed 2515 r2515Den 2640 16 83 := by decide +kernel
private theorem r2515G166 : Budget r2515Packed 2515 r2515Den 2656 16 192 := by decide +kernel
private theorem r2515G167 : Budget r2515Packed 2515 r2515Den 2672 16 189 := by decide +kernel
private theorem r2515G168 : Budget r2515Packed 2515 r2515Den 2688 16 4 := by decide +kernel
private theorem r2515G169 : Budget r2515Packed 2515 r2515Den 2704 4 0 := by decide +kernel
private theorem r2515S2304N32 : Budget r2515Packed 2515 r2515Den 2304 32 2 := @join r2515Packed 2515 r2515Den 2304 16 16 1 1 r2515G144 r2515G145
private theorem r2515S2336N32 : Budget r2515Packed 2515 r2515Den 2336 32 2 := @join r2515Packed 2515 r2515Den 2336 16 16 1 1 r2515G146 r2515G147
private theorem r2515S2368N32 : Budget r2515Packed 2515 r2515Den 2368 32 48 := @join r2515Packed 2515 r2515Den 2368 16 16 2 46 r2515G148 r2515G149
private theorem r2515S2400N32 : Budget r2515Packed 2515 r2515Den 2400 32 70 := @join r2515Packed 2515 r2515Den 2400 16 16 43 27 r2515G150 r2515G151
private theorem r2515S2432N32 : Budget r2515Packed 2515 r2515Den 2432 32 45 := @join r2515Packed 2515 r2515Den 2432 16 16 15 30 r2515G152 r2515G153
private theorem r2515S2464N32 : Budget r2515Packed 2515 r2515Den 2464 32 57 := @join r2515Packed 2515 r2515Den 2464 16 16 21 36 r2515G154 r2515G155
private theorem r2515S2496N32 : Budget r2515Packed 2515 r2515Den 2496 32 157 := @join r2515Packed 2515 r2515Den 2496 16 16 121 36 r2515G156 r2515G157
private theorem r2515S2528N32 : Budget r2515Packed 2515 r2515Den 2528 32 54 := @join r2515Packed 2515 r2515Den 2528 16 16 32 22 r2515G158 r2515G159
private theorem r2515S2560N32 : Budget r2515Packed 2515 r2515Den 2560 32 106 := @join r2515Packed 2515 r2515Den 2560 16 16 39 67 r2515G160 r2515G161
private theorem r2515S2592N32 : Budget r2515Packed 2515 r2515Den 2592 32 168 := @join r2515Packed 2515 r2515Den 2592 16 16 101 67 r2515G162 r2515G163
private theorem r2515S2624N32 : Budget r2515Packed 2515 r2515Den 2624 32 175 := @join r2515Packed 2515 r2515Den 2624 16 16 92 83 r2515G164 r2515G165
private theorem r2515S2656N32 : Budget r2515Packed 2515 r2515Den 2656 32 381 := @join r2515Packed 2515 r2515Den 2656 16 16 192 189 r2515G166 r2515G167
private theorem r2515S2688N20 : Budget r2515Packed 2515 r2515Den 2688 20 4 := @join r2515Packed 2515 r2515Den 2688 16 4 4 0 r2515G168 r2515G169
private theorem r2515S2304N64 : Budget r2515Packed 2515 r2515Den 2304 64 4 := @join r2515Packed 2515 r2515Den 2304 32 32 2 2 r2515S2304N32 r2515S2336N32
private theorem r2515S2368N64 : Budget r2515Packed 2515 r2515Den 2368 64 118 := @join r2515Packed 2515 r2515Den 2368 32 32 48 70 r2515S2368N32 r2515S2400N32
private theorem r2515S2432N64 : Budget r2515Packed 2515 r2515Den 2432 64 102 := @join r2515Packed 2515 r2515Den 2432 32 32 45 57 r2515S2432N32 r2515S2464N32
private theorem r2515S2496N64 : Budget r2515Packed 2515 r2515Den 2496 64 211 := @join r2515Packed 2515 r2515Den 2496 32 32 157 54 r2515S2496N32 r2515S2528N32
private theorem r2515S2560N64 : Budget r2515Packed 2515 r2515Den 2560 64 274 := @join r2515Packed 2515 r2515Den 2560 32 32 106 168 r2515S2560N32 r2515S2592N32
private theorem r2515S2624N64 : Budget r2515Packed 2515 r2515Den 2624 64 556 := @join r2515Packed 2515 r2515Den 2624 32 32 175 381 r2515S2624N32 r2515S2656N32
private theorem r2515S2304N128 : Budget r2515Packed 2515 r2515Den 2304 128 122 := @join r2515Packed 2515 r2515Den 2304 64 64 4 118 r2515S2304N64 r2515S2368N64
private theorem r2515S2432N128 : Budget r2515Packed 2515 r2515Den 2432 128 313 := @join r2515Packed 2515 r2515Den 2432 64 64 102 211 r2515S2432N64 r2515S2496N64
private theorem r2515S2560N128 : Budget r2515Packed 2515 r2515Den 2560 128 830 := @join r2515Packed 2515 r2515Den 2560 64 64 274 556 r2515S2560N64 r2515S2624N64
private theorem r2515S2304N256 : Budget r2515Packed 2515 r2515Den 2304 256 435 := @join r2515Packed 2515 r2515Den 2304 128 128 122 313 r2515S2304N128 r2515S2432N128
private theorem r2515S2560N148 : Budget r2515Packed 2515 r2515Den 2560 148 834 := @join r2515Packed 2515 r2515Den 2560 128 20 830 4 r2515S2560N128 r2515S2688N20
private theorem r2515S2304N404 : Budget r2515Packed 2515 r2515Den 2304 404 1269 := @join r2515Packed 2515 r2515Den 2304 256 148 435 834 r2515S2304N256 r2515S2560N148
theorem r2515Part3 : Budget r2515Packed 2515 r2515Den 2304 404 1269 := r2515S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
