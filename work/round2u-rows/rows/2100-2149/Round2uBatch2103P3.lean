import Round2uBatch2103Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2103G144 : Budget r2103Packed 2103 r2103Den 2304 16 1 := by decide +kernel
private theorem r2103G145 : Budget r2103Packed 2103 r2103Den 2320 16 1 := by decide +kernel
private theorem r2103G146 : Budget r2103Packed 2103 r2103Den 2336 16 1 := by decide +kernel
private theorem r2103G147 : Budget r2103Packed 2103 r2103Den 2352 16 1 := by decide +kernel
private theorem r2103G148 : Budget r2103Packed 2103 r2103Den 2368 16 1 := by decide +kernel
private theorem r2103G149 : Budget r2103Packed 2103 r2103Den 2384 16 1 := by decide +kernel
private theorem r2103G150 : Budget r2103Packed 2103 r2103Den 2400 16 1 := by decide +kernel
private theorem r2103G151 : Budget r2103Packed 2103 r2103Den 2416 16 1 := by decide +kernel
private theorem r2103G152 : Budget r2103Packed 2103 r2103Den 2432 16 1 := by decide +kernel
private theorem r2103G153 : Budget r2103Packed 2103 r2103Den 2448 16 1 := by decide +kernel
private theorem r2103G154 : Budget r2103Packed 2103 r2103Den 2464 16 1 := by decide +kernel
private theorem r2103G155 : Budget r2103Packed 2103 r2103Den 2480 16 1 := by decide +kernel
private theorem r2103G156 : Budget r2103Packed 2103 r2103Den 2496 16 1 := by decide +kernel
private theorem r2103G157 : Budget r2103Packed 2103 r2103Den 2512 16 1 := by decide +kernel
private theorem r2103G158 : Budget r2103Packed 2103 r2103Den 2528 16 1 := by decide +kernel
private theorem r2103G159 : Budget r2103Packed 2103 r2103Den 2544 16 1 := by decide +kernel
private theorem r2103G160 : Budget r2103Packed 2103 r2103Den 2560 16 1 := by decide +kernel
private theorem r2103G161 : Budget r2103Packed 2103 r2103Den 2576 16 1 := by decide +kernel
private theorem r2103G162 : Budget r2103Packed 2103 r2103Den 2592 16 1 := by decide +kernel
private theorem r2103G163 : Budget r2103Packed 2103 r2103Den 2608 16 1 := by decide +kernel
private theorem r2103G164 : Budget r2103Packed 2103 r2103Den 2624 16 1 := by decide +kernel
private theorem r2103G165 : Budget r2103Packed 2103 r2103Den 2640 16 1 := by decide +kernel
private theorem r2103G166 : Budget r2103Packed 2103 r2103Den 2656 16 1 := by decide +kernel
private theorem r2103G167 : Budget r2103Packed 2103 r2103Den 2672 16 1 := by decide +kernel
private theorem r2103G168 : Budget r2103Packed 2103 r2103Den 2688 16 1 := by decide +kernel
private theorem r2103G169 : Budget r2103Packed 2103 r2103Den 2704 4 0 := by decide +kernel
private theorem r2103S2304N32 : Budget r2103Packed 2103 r2103Den 2304 32 2 := @join r2103Packed 2103 r2103Den 2304 16 16 1 1 r2103G144 r2103G145
private theorem r2103S2336N32 : Budget r2103Packed 2103 r2103Den 2336 32 2 := @join r2103Packed 2103 r2103Den 2336 16 16 1 1 r2103G146 r2103G147
private theorem r2103S2368N32 : Budget r2103Packed 2103 r2103Den 2368 32 2 := @join r2103Packed 2103 r2103Den 2368 16 16 1 1 r2103G148 r2103G149
private theorem r2103S2400N32 : Budget r2103Packed 2103 r2103Den 2400 32 2 := @join r2103Packed 2103 r2103Den 2400 16 16 1 1 r2103G150 r2103G151
private theorem r2103S2432N32 : Budget r2103Packed 2103 r2103Den 2432 32 2 := @join r2103Packed 2103 r2103Den 2432 16 16 1 1 r2103G152 r2103G153
private theorem r2103S2464N32 : Budget r2103Packed 2103 r2103Den 2464 32 2 := @join r2103Packed 2103 r2103Den 2464 16 16 1 1 r2103G154 r2103G155
private theorem r2103S2496N32 : Budget r2103Packed 2103 r2103Den 2496 32 2 := @join r2103Packed 2103 r2103Den 2496 16 16 1 1 r2103G156 r2103G157
private theorem r2103S2528N32 : Budget r2103Packed 2103 r2103Den 2528 32 2 := @join r2103Packed 2103 r2103Den 2528 16 16 1 1 r2103G158 r2103G159
private theorem r2103S2560N32 : Budget r2103Packed 2103 r2103Den 2560 32 2 := @join r2103Packed 2103 r2103Den 2560 16 16 1 1 r2103G160 r2103G161
private theorem r2103S2592N32 : Budget r2103Packed 2103 r2103Den 2592 32 2 := @join r2103Packed 2103 r2103Den 2592 16 16 1 1 r2103G162 r2103G163
private theorem r2103S2624N32 : Budget r2103Packed 2103 r2103Den 2624 32 2 := @join r2103Packed 2103 r2103Den 2624 16 16 1 1 r2103G164 r2103G165
private theorem r2103S2656N32 : Budget r2103Packed 2103 r2103Den 2656 32 2 := @join r2103Packed 2103 r2103Den 2656 16 16 1 1 r2103G166 r2103G167
private theorem r2103S2688N20 : Budget r2103Packed 2103 r2103Den 2688 20 1 := @join r2103Packed 2103 r2103Den 2688 16 4 1 0 r2103G168 r2103G169
private theorem r2103S2304N64 : Budget r2103Packed 2103 r2103Den 2304 64 4 := @join r2103Packed 2103 r2103Den 2304 32 32 2 2 r2103S2304N32 r2103S2336N32
private theorem r2103S2368N64 : Budget r2103Packed 2103 r2103Den 2368 64 4 := @join r2103Packed 2103 r2103Den 2368 32 32 2 2 r2103S2368N32 r2103S2400N32
private theorem r2103S2432N64 : Budget r2103Packed 2103 r2103Den 2432 64 4 := @join r2103Packed 2103 r2103Den 2432 32 32 2 2 r2103S2432N32 r2103S2464N32
private theorem r2103S2496N64 : Budget r2103Packed 2103 r2103Den 2496 64 4 := @join r2103Packed 2103 r2103Den 2496 32 32 2 2 r2103S2496N32 r2103S2528N32
private theorem r2103S2560N64 : Budget r2103Packed 2103 r2103Den 2560 64 4 := @join r2103Packed 2103 r2103Den 2560 32 32 2 2 r2103S2560N32 r2103S2592N32
private theorem r2103S2624N64 : Budget r2103Packed 2103 r2103Den 2624 64 4 := @join r2103Packed 2103 r2103Den 2624 32 32 2 2 r2103S2624N32 r2103S2656N32
private theorem r2103S2304N128 : Budget r2103Packed 2103 r2103Den 2304 128 8 := @join r2103Packed 2103 r2103Den 2304 64 64 4 4 r2103S2304N64 r2103S2368N64
private theorem r2103S2432N128 : Budget r2103Packed 2103 r2103Den 2432 128 8 := @join r2103Packed 2103 r2103Den 2432 64 64 4 4 r2103S2432N64 r2103S2496N64
private theorem r2103S2560N128 : Budget r2103Packed 2103 r2103Den 2560 128 8 := @join r2103Packed 2103 r2103Den 2560 64 64 4 4 r2103S2560N64 r2103S2624N64
private theorem r2103S2304N256 : Budget r2103Packed 2103 r2103Den 2304 256 16 := @join r2103Packed 2103 r2103Den 2304 128 128 8 8 r2103S2304N128 r2103S2432N128
private theorem r2103S2560N148 : Budget r2103Packed 2103 r2103Den 2560 148 9 := @join r2103Packed 2103 r2103Den 2560 128 20 8 1 r2103S2560N128 r2103S2688N20
private theorem r2103S2304N404 : Budget r2103Packed 2103 r2103Den 2304 404 25 := @join r2103Packed 2103 r2103Den 2304 256 148 16 9 r2103S2304N256 r2103S2560N148
theorem r2103Part3 : Budget r2103Packed 2103 r2103Den 2304 404 25 := r2103S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
