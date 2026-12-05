import Round2uBatch2069Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2069G144 : Budget r2069Packed 2069 r2069Den 2304 16 1 := by decide +kernel
private theorem r2069G145 : Budget r2069Packed 2069 r2069Den 2320 16 1 := by decide +kernel
private theorem r2069G146 : Budget r2069Packed 2069 r2069Den 2336 16 1 := by decide +kernel
private theorem r2069G147 : Budget r2069Packed 2069 r2069Den 2352 16 1 := by decide +kernel
private theorem r2069G148 : Budget r2069Packed 2069 r2069Den 2368 16 1 := by decide +kernel
private theorem r2069G149 : Budget r2069Packed 2069 r2069Den 2384 16 1 := by decide +kernel
private theorem r2069G150 : Budget r2069Packed 2069 r2069Den 2400 16 1 := by decide +kernel
private theorem r2069G151 : Budget r2069Packed 2069 r2069Den 2416 16 1 := by decide +kernel
private theorem r2069G152 : Budget r2069Packed 2069 r2069Den 2432 16 1 := by decide +kernel
private theorem r2069G153 : Budget r2069Packed 2069 r2069Den 2448 16 1 := by decide +kernel
private theorem r2069G154 : Budget r2069Packed 2069 r2069Den 2464 16 1 := by decide +kernel
private theorem r2069G155 : Budget r2069Packed 2069 r2069Den 2480 16 1 := by decide +kernel
private theorem r2069G156 : Budget r2069Packed 2069 r2069Den 2496 16 1 := by decide +kernel
private theorem r2069G157 : Budget r2069Packed 2069 r2069Den 2512 16 1 := by decide +kernel
private theorem r2069G158 : Budget r2069Packed 2069 r2069Den 2528 16 1 := by decide +kernel
private theorem r2069G159 : Budget r2069Packed 2069 r2069Den 2544 16 1 := by decide +kernel
private theorem r2069G160 : Budget r2069Packed 2069 r2069Den 2560 16 1 := by decide +kernel
private theorem r2069G161 : Budget r2069Packed 2069 r2069Den 2576 16 1 := by decide +kernel
private theorem r2069G162 : Budget r2069Packed 2069 r2069Den 2592 16 1 := by decide +kernel
private theorem r2069G163 : Budget r2069Packed 2069 r2069Den 2608 16 1 := by decide +kernel
private theorem r2069G164 : Budget r2069Packed 2069 r2069Den 2624 16 1 := by decide +kernel
private theorem r2069G165 : Budget r2069Packed 2069 r2069Den 2640 16 1 := by decide +kernel
private theorem r2069G166 : Budget r2069Packed 2069 r2069Den 2656 16 1 := by decide +kernel
private theorem r2069G167 : Budget r2069Packed 2069 r2069Den 2672 16 1 := by decide +kernel
private theorem r2069G168 : Budget r2069Packed 2069 r2069Den 2688 16 1 := by decide +kernel
private theorem r2069G169 : Budget r2069Packed 2069 r2069Den 2704 4 0 := by decide +kernel
private theorem r2069S2304N32 : Budget r2069Packed 2069 r2069Den 2304 32 2 := @join r2069Packed 2069 r2069Den 2304 16 16 1 1 r2069G144 r2069G145
private theorem r2069S2336N32 : Budget r2069Packed 2069 r2069Den 2336 32 2 := @join r2069Packed 2069 r2069Den 2336 16 16 1 1 r2069G146 r2069G147
private theorem r2069S2368N32 : Budget r2069Packed 2069 r2069Den 2368 32 2 := @join r2069Packed 2069 r2069Den 2368 16 16 1 1 r2069G148 r2069G149
private theorem r2069S2400N32 : Budget r2069Packed 2069 r2069Den 2400 32 2 := @join r2069Packed 2069 r2069Den 2400 16 16 1 1 r2069G150 r2069G151
private theorem r2069S2432N32 : Budget r2069Packed 2069 r2069Den 2432 32 2 := @join r2069Packed 2069 r2069Den 2432 16 16 1 1 r2069G152 r2069G153
private theorem r2069S2464N32 : Budget r2069Packed 2069 r2069Den 2464 32 2 := @join r2069Packed 2069 r2069Den 2464 16 16 1 1 r2069G154 r2069G155
private theorem r2069S2496N32 : Budget r2069Packed 2069 r2069Den 2496 32 2 := @join r2069Packed 2069 r2069Den 2496 16 16 1 1 r2069G156 r2069G157
private theorem r2069S2528N32 : Budget r2069Packed 2069 r2069Den 2528 32 2 := @join r2069Packed 2069 r2069Den 2528 16 16 1 1 r2069G158 r2069G159
private theorem r2069S2560N32 : Budget r2069Packed 2069 r2069Den 2560 32 2 := @join r2069Packed 2069 r2069Den 2560 16 16 1 1 r2069G160 r2069G161
private theorem r2069S2592N32 : Budget r2069Packed 2069 r2069Den 2592 32 2 := @join r2069Packed 2069 r2069Den 2592 16 16 1 1 r2069G162 r2069G163
private theorem r2069S2624N32 : Budget r2069Packed 2069 r2069Den 2624 32 2 := @join r2069Packed 2069 r2069Den 2624 16 16 1 1 r2069G164 r2069G165
private theorem r2069S2656N32 : Budget r2069Packed 2069 r2069Den 2656 32 2 := @join r2069Packed 2069 r2069Den 2656 16 16 1 1 r2069G166 r2069G167
private theorem r2069S2688N20 : Budget r2069Packed 2069 r2069Den 2688 20 1 := @join r2069Packed 2069 r2069Den 2688 16 4 1 0 r2069G168 r2069G169
private theorem r2069S2304N64 : Budget r2069Packed 2069 r2069Den 2304 64 4 := @join r2069Packed 2069 r2069Den 2304 32 32 2 2 r2069S2304N32 r2069S2336N32
private theorem r2069S2368N64 : Budget r2069Packed 2069 r2069Den 2368 64 4 := @join r2069Packed 2069 r2069Den 2368 32 32 2 2 r2069S2368N32 r2069S2400N32
private theorem r2069S2432N64 : Budget r2069Packed 2069 r2069Den 2432 64 4 := @join r2069Packed 2069 r2069Den 2432 32 32 2 2 r2069S2432N32 r2069S2464N32
private theorem r2069S2496N64 : Budget r2069Packed 2069 r2069Den 2496 64 4 := @join r2069Packed 2069 r2069Den 2496 32 32 2 2 r2069S2496N32 r2069S2528N32
private theorem r2069S2560N64 : Budget r2069Packed 2069 r2069Den 2560 64 4 := @join r2069Packed 2069 r2069Den 2560 32 32 2 2 r2069S2560N32 r2069S2592N32
private theorem r2069S2624N64 : Budget r2069Packed 2069 r2069Den 2624 64 4 := @join r2069Packed 2069 r2069Den 2624 32 32 2 2 r2069S2624N32 r2069S2656N32
private theorem r2069S2304N128 : Budget r2069Packed 2069 r2069Den 2304 128 8 := @join r2069Packed 2069 r2069Den 2304 64 64 4 4 r2069S2304N64 r2069S2368N64
private theorem r2069S2432N128 : Budget r2069Packed 2069 r2069Den 2432 128 8 := @join r2069Packed 2069 r2069Den 2432 64 64 4 4 r2069S2432N64 r2069S2496N64
private theorem r2069S2560N128 : Budget r2069Packed 2069 r2069Den 2560 128 8 := @join r2069Packed 2069 r2069Den 2560 64 64 4 4 r2069S2560N64 r2069S2624N64
private theorem r2069S2304N256 : Budget r2069Packed 2069 r2069Den 2304 256 16 := @join r2069Packed 2069 r2069Den 2304 128 128 8 8 r2069S2304N128 r2069S2432N128
private theorem r2069S2560N148 : Budget r2069Packed 2069 r2069Den 2560 148 9 := @join r2069Packed 2069 r2069Den 2560 128 20 8 1 r2069S2560N128 r2069S2688N20
private theorem r2069S2304N404 : Budget r2069Packed 2069 r2069Den 2304 404 25 := @join r2069Packed 2069 r2069Den 2304 256 148 16 9 r2069S2304N256 r2069S2560N148
theorem r2069Part3 : Budget r2069Packed 2069 r2069Den 2304 404 25 := r2069S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
