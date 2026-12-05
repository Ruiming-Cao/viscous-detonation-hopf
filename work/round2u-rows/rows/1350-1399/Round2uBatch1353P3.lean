import Round2uBatch1353Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r1353G144 : Budget r1353Packed 1353 r1353Den 2304 16 1 := by decide +kernel
private theorem r1353G145 : Budget r1353Packed 1353 r1353Den 2320 16 1 := by decide +kernel
private theorem r1353G146 : Budget r1353Packed 1353 r1353Den 2336 16 1 := by decide +kernel
private theorem r1353G147 : Budget r1353Packed 1353 r1353Den 2352 16 1 := by decide +kernel
private theorem r1353G148 : Budget r1353Packed 1353 r1353Den 2368 16 1 := by decide +kernel
private theorem r1353G149 : Budget r1353Packed 1353 r1353Den 2384 16 1 := by decide +kernel
private theorem r1353G150 : Budget r1353Packed 1353 r1353Den 2400 16 1 := by decide +kernel
private theorem r1353G151 : Budget r1353Packed 1353 r1353Den 2416 16 1 := by decide +kernel
private theorem r1353G152 : Budget r1353Packed 1353 r1353Den 2432 16 1 := by decide +kernel
private theorem r1353G153 : Budget r1353Packed 1353 r1353Den 2448 16 1 := by decide +kernel
private theorem r1353G154 : Budget r1353Packed 1353 r1353Den 2464 16 1 := by decide +kernel
private theorem r1353G155 : Budget r1353Packed 1353 r1353Den 2480 16 1 := by decide +kernel
private theorem r1353G156 : Budget r1353Packed 1353 r1353Den 2496 16 1 := by decide +kernel
private theorem r1353G157 : Budget r1353Packed 1353 r1353Den 2512 16 1 := by decide +kernel
private theorem r1353G158 : Budget r1353Packed 1353 r1353Den 2528 16 1 := by decide +kernel
private theorem r1353G159 : Budget r1353Packed 1353 r1353Den 2544 16 1 := by decide +kernel
private theorem r1353G160 : Budget r1353Packed 1353 r1353Den 2560 16 1 := by decide +kernel
private theorem r1353G161 : Budget r1353Packed 1353 r1353Den 2576 16 1 := by decide +kernel
private theorem r1353G162 : Budget r1353Packed 1353 r1353Den 2592 16 1 := by decide +kernel
private theorem r1353G163 : Budget r1353Packed 1353 r1353Den 2608 16 1 := by decide +kernel
private theorem r1353G164 : Budget r1353Packed 1353 r1353Den 2624 16 1 := by decide +kernel
private theorem r1353G165 : Budget r1353Packed 1353 r1353Den 2640 16 1 := by decide +kernel
private theorem r1353G166 : Budget r1353Packed 1353 r1353Den 2656 16 1 := by decide +kernel
private theorem r1353G167 : Budget r1353Packed 1353 r1353Den 2672 16 1 := by decide +kernel
private theorem r1353G168 : Budget r1353Packed 1353 r1353Den 2688 16 1 := by decide +kernel
private theorem r1353G169 : Budget r1353Packed 1353 r1353Den 2704 4 0 := by decide +kernel
private theorem r1353S2304N32 : Budget r1353Packed 1353 r1353Den 2304 32 2 := @join r1353Packed 1353 r1353Den 2304 16 16 1 1 r1353G144 r1353G145
private theorem r1353S2336N32 : Budget r1353Packed 1353 r1353Den 2336 32 2 := @join r1353Packed 1353 r1353Den 2336 16 16 1 1 r1353G146 r1353G147
private theorem r1353S2368N32 : Budget r1353Packed 1353 r1353Den 2368 32 2 := @join r1353Packed 1353 r1353Den 2368 16 16 1 1 r1353G148 r1353G149
private theorem r1353S2400N32 : Budget r1353Packed 1353 r1353Den 2400 32 2 := @join r1353Packed 1353 r1353Den 2400 16 16 1 1 r1353G150 r1353G151
private theorem r1353S2432N32 : Budget r1353Packed 1353 r1353Den 2432 32 2 := @join r1353Packed 1353 r1353Den 2432 16 16 1 1 r1353G152 r1353G153
private theorem r1353S2464N32 : Budget r1353Packed 1353 r1353Den 2464 32 2 := @join r1353Packed 1353 r1353Den 2464 16 16 1 1 r1353G154 r1353G155
private theorem r1353S2496N32 : Budget r1353Packed 1353 r1353Den 2496 32 2 := @join r1353Packed 1353 r1353Den 2496 16 16 1 1 r1353G156 r1353G157
private theorem r1353S2528N32 : Budget r1353Packed 1353 r1353Den 2528 32 2 := @join r1353Packed 1353 r1353Den 2528 16 16 1 1 r1353G158 r1353G159
private theorem r1353S2560N32 : Budget r1353Packed 1353 r1353Den 2560 32 2 := @join r1353Packed 1353 r1353Den 2560 16 16 1 1 r1353G160 r1353G161
private theorem r1353S2592N32 : Budget r1353Packed 1353 r1353Den 2592 32 2 := @join r1353Packed 1353 r1353Den 2592 16 16 1 1 r1353G162 r1353G163
private theorem r1353S2624N32 : Budget r1353Packed 1353 r1353Den 2624 32 2 := @join r1353Packed 1353 r1353Den 2624 16 16 1 1 r1353G164 r1353G165
private theorem r1353S2656N32 : Budget r1353Packed 1353 r1353Den 2656 32 2 := @join r1353Packed 1353 r1353Den 2656 16 16 1 1 r1353G166 r1353G167
private theorem r1353S2688N20 : Budget r1353Packed 1353 r1353Den 2688 20 1 := @join r1353Packed 1353 r1353Den 2688 16 4 1 0 r1353G168 r1353G169
private theorem r1353S2304N64 : Budget r1353Packed 1353 r1353Den 2304 64 4 := @join r1353Packed 1353 r1353Den 2304 32 32 2 2 r1353S2304N32 r1353S2336N32
private theorem r1353S2368N64 : Budget r1353Packed 1353 r1353Den 2368 64 4 := @join r1353Packed 1353 r1353Den 2368 32 32 2 2 r1353S2368N32 r1353S2400N32
private theorem r1353S2432N64 : Budget r1353Packed 1353 r1353Den 2432 64 4 := @join r1353Packed 1353 r1353Den 2432 32 32 2 2 r1353S2432N32 r1353S2464N32
private theorem r1353S2496N64 : Budget r1353Packed 1353 r1353Den 2496 64 4 := @join r1353Packed 1353 r1353Den 2496 32 32 2 2 r1353S2496N32 r1353S2528N32
private theorem r1353S2560N64 : Budget r1353Packed 1353 r1353Den 2560 64 4 := @join r1353Packed 1353 r1353Den 2560 32 32 2 2 r1353S2560N32 r1353S2592N32
private theorem r1353S2624N64 : Budget r1353Packed 1353 r1353Den 2624 64 4 := @join r1353Packed 1353 r1353Den 2624 32 32 2 2 r1353S2624N32 r1353S2656N32
private theorem r1353S2304N128 : Budget r1353Packed 1353 r1353Den 2304 128 8 := @join r1353Packed 1353 r1353Den 2304 64 64 4 4 r1353S2304N64 r1353S2368N64
private theorem r1353S2432N128 : Budget r1353Packed 1353 r1353Den 2432 128 8 := @join r1353Packed 1353 r1353Den 2432 64 64 4 4 r1353S2432N64 r1353S2496N64
private theorem r1353S2560N128 : Budget r1353Packed 1353 r1353Den 2560 128 8 := @join r1353Packed 1353 r1353Den 2560 64 64 4 4 r1353S2560N64 r1353S2624N64
private theorem r1353S2304N256 : Budget r1353Packed 1353 r1353Den 2304 256 16 := @join r1353Packed 1353 r1353Den 2304 128 128 8 8 r1353S2304N128 r1353S2432N128
private theorem r1353S2560N148 : Budget r1353Packed 1353 r1353Den 2560 148 9 := @join r1353Packed 1353 r1353Den 2560 128 20 8 1 r1353S2560N128 r1353S2688N20
private theorem r1353S2304N404 : Budget r1353Packed 1353 r1353Den 2304 404 25 := @join r1353Packed 1353 r1353Den 2304 256 148 16 9 r1353S2304N256 r1353S2560N148
theorem r1353Part3 : Budget r1353Packed 1353 r1353Den 2304 404 25 := r1353S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
