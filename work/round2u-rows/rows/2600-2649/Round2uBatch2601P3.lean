import Round2uBatch2601Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2601G144 : Budget r2601Packed 2601 r2601Den 2304 16 1 := by decide +kernel
private theorem r2601G145 : Budget r2601Packed 2601 r2601Den 2320 16 1 := by decide +kernel
private theorem r2601G146 : Budget r2601Packed 2601 r2601Den 2336 16 1 := by decide +kernel
private theorem r2601G147 : Budget r2601Packed 2601 r2601Den 2352 16 1 := by decide +kernel
private theorem r2601G148 : Budget r2601Packed 2601 r2601Den 2368 16 2 := by decide +kernel
private theorem r2601G149 : Budget r2601Packed 2601 r2601Den 2384 16 61 := by decide +kernel
private theorem r2601G150 : Budget r2601Packed 2601 r2601Den 2400 16 75 := by decide +kernel
private theorem r2601G151 : Budget r2601Packed 2601 r2601Den 2416 16 47 := by decide +kernel
private theorem r2601G152 : Budget r2601Packed 2601 r2601Den 2432 16 42 := by decide +kernel
private theorem r2601G153 : Budget r2601Packed 2601 r2601Den 2448 16 42 := by decide +kernel
private theorem r2601G154 : Budget r2601Packed 2601 r2601Den 2464 16 44 := by decide +kernel
private theorem r2601G155 : Budget r2601Packed 2601 r2601Den 2480 16 20 := by decide +kernel
private theorem r2601G156 : Budget r2601Packed 2601 r2601Den 2496 16 12 := by decide +kernel
private theorem r2601G157 : Budget r2601Packed 2601 r2601Den 2512 16 46 := by decide +kernel
private theorem r2601G158 : Budget r2601Packed 2601 r2601Den 2528 16 49 := by decide +kernel
private theorem r2601G159 : Budget r2601Packed 2601 r2601Den 2544 16 59 := by decide +kernel
private theorem r2601G160 : Budget r2601Packed 2601 r2601Den 2560 16 112 := by decide +kernel
private theorem r2601G161 : Budget r2601Packed 2601 r2601Den 2576 16 91 := by decide +kernel
private theorem r2601G162 : Budget r2601Packed 2601 r2601Den 2592 16 139 := by decide +kernel
private theorem r2601G163 : Budget r2601Packed 2601 r2601Den 2608 16 230 := by decide +kernel
private theorem r2601G164 : Budget r2601Packed 2601 r2601Den 2624 16 155 := by decide +kernel
private theorem r2601G165 : Budget r2601Packed 2601 r2601Den 2640 16 198 := by decide +kernel
private theorem r2601G166 : Budget r2601Packed 2601 r2601Den 2656 16 226 := by decide +kernel
private theorem r2601G167 : Budget r2601Packed 2601 r2601Den 2672 16 269 := by decide +kernel
private theorem r2601G168 : Budget r2601Packed 2601 r2601Den 2688 16 7 := by decide +kernel
private theorem r2601G169 : Budget r2601Packed 2601 r2601Den 2704 4 0 := by decide +kernel
private theorem r2601S2304N32 : Budget r2601Packed 2601 r2601Den 2304 32 2 := @join r2601Packed 2601 r2601Den 2304 16 16 1 1 r2601G144 r2601G145
private theorem r2601S2336N32 : Budget r2601Packed 2601 r2601Den 2336 32 2 := @join r2601Packed 2601 r2601Den 2336 16 16 1 1 r2601G146 r2601G147
private theorem r2601S2368N32 : Budget r2601Packed 2601 r2601Den 2368 32 63 := @join r2601Packed 2601 r2601Den 2368 16 16 2 61 r2601G148 r2601G149
private theorem r2601S2400N32 : Budget r2601Packed 2601 r2601Den 2400 32 122 := @join r2601Packed 2601 r2601Den 2400 16 16 75 47 r2601G150 r2601G151
private theorem r2601S2432N32 : Budget r2601Packed 2601 r2601Den 2432 32 84 := @join r2601Packed 2601 r2601Den 2432 16 16 42 42 r2601G152 r2601G153
private theorem r2601S2464N32 : Budget r2601Packed 2601 r2601Den 2464 32 64 := @join r2601Packed 2601 r2601Den 2464 16 16 44 20 r2601G154 r2601G155
private theorem r2601S2496N32 : Budget r2601Packed 2601 r2601Den 2496 32 58 := @join r2601Packed 2601 r2601Den 2496 16 16 12 46 r2601G156 r2601G157
private theorem r2601S2528N32 : Budget r2601Packed 2601 r2601Den 2528 32 108 := @join r2601Packed 2601 r2601Den 2528 16 16 49 59 r2601G158 r2601G159
private theorem r2601S2560N32 : Budget r2601Packed 2601 r2601Den 2560 32 203 := @join r2601Packed 2601 r2601Den 2560 16 16 112 91 r2601G160 r2601G161
private theorem r2601S2592N32 : Budget r2601Packed 2601 r2601Den 2592 32 369 := @join r2601Packed 2601 r2601Den 2592 16 16 139 230 r2601G162 r2601G163
private theorem r2601S2624N32 : Budget r2601Packed 2601 r2601Den 2624 32 353 := @join r2601Packed 2601 r2601Den 2624 16 16 155 198 r2601G164 r2601G165
private theorem r2601S2656N32 : Budget r2601Packed 2601 r2601Den 2656 32 495 := @join r2601Packed 2601 r2601Den 2656 16 16 226 269 r2601G166 r2601G167
private theorem r2601S2688N20 : Budget r2601Packed 2601 r2601Den 2688 20 7 := @join r2601Packed 2601 r2601Den 2688 16 4 7 0 r2601G168 r2601G169
private theorem r2601S2304N64 : Budget r2601Packed 2601 r2601Den 2304 64 4 := @join r2601Packed 2601 r2601Den 2304 32 32 2 2 r2601S2304N32 r2601S2336N32
private theorem r2601S2368N64 : Budget r2601Packed 2601 r2601Den 2368 64 185 := @join r2601Packed 2601 r2601Den 2368 32 32 63 122 r2601S2368N32 r2601S2400N32
private theorem r2601S2432N64 : Budget r2601Packed 2601 r2601Den 2432 64 148 := @join r2601Packed 2601 r2601Den 2432 32 32 84 64 r2601S2432N32 r2601S2464N32
private theorem r2601S2496N64 : Budget r2601Packed 2601 r2601Den 2496 64 166 := @join r2601Packed 2601 r2601Den 2496 32 32 58 108 r2601S2496N32 r2601S2528N32
private theorem r2601S2560N64 : Budget r2601Packed 2601 r2601Den 2560 64 572 := @join r2601Packed 2601 r2601Den 2560 32 32 203 369 r2601S2560N32 r2601S2592N32
private theorem r2601S2624N64 : Budget r2601Packed 2601 r2601Den 2624 64 848 := @join r2601Packed 2601 r2601Den 2624 32 32 353 495 r2601S2624N32 r2601S2656N32
private theorem r2601S2304N128 : Budget r2601Packed 2601 r2601Den 2304 128 189 := @join r2601Packed 2601 r2601Den 2304 64 64 4 185 r2601S2304N64 r2601S2368N64
private theorem r2601S2432N128 : Budget r2601Packed 2601 r2601Den 2432 128 314 := @join r2601Packed 2601 r2601Den 2432 64 64 148 166 r2601S2432N64 r2601S2496N64
private theorem r2601S2560N128 : Budget r2601Packed 2601 r2601Den 2560 128 1420 := @join r2601Packed 2601 r2601Den 2560 64 64 572 848 r2601S2560N64 r2601S2624N64
private theorem r2601S2304N256 : Budget r2601Packed 2601 r2601Den 2304 256 503 := @join r2601Packed 2601 r2601Den 2304 128 128 189 314 r2601S2304N128 r2601S2432N128
private theorem r2601S2560N148 : Budget r2601Packed 2601 r2601Den 2560 148 1427 := @join r2601Packed 2601 r2601Den 2560 128 20 1420 7 r2601S2560N128 r2601S2688N20
private theorem r2601S2304N404 : Budget r2601Packed 2601 r2601Den 2304 404 1930 := @join r2601Packed 2601 r2601Den 2304 256 148 503 1427 r2601S2304N256 r2601S2560N148
theorem r2601Part3 : Budget r2601Packed 2601 r2601Den 2304 404 1930 := r2601S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
