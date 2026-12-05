import Round2uBatch2695Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2695G144 : Budget r2695Packed 2695 r2695Den 2304 16 1 := by decide +kernel
private theorem r2695G145 : Budget r2695Packed 2695 r2695Den 2320 16 1 := by decide +kernel
private theorem r2695G146 : Budget r2695Packed 2695 r2695Den 2336 16 1 := by decide +kernel
private theorem r2695G147 : Budget r2695Packed 2695 r2695Den 2352 16 1 := by decide +kernel
private theorem r2695G148 : Budget r2695Packed 2695 r2695Den 2368 16 2 := by decide +kernel
private theorem r2695G149 : Budget r2695Packed 2695 r2695Den 2384 16 90 := by decide +kernel
private theorem r2695G150 : Budget r2695Packed 2695 r2695Den 2400 16 64 := by decide +kernel
private theorem r2695G151 : Budget r2695Packed 2695 r2695Den 2416 16 49 := by decide +kernel
private theorem r2695G152 : Budget r2695Packed 2695 r2695Den 2432 16 27 := by decide +kernel
private theorem r2695G153 : Budget r2695Packed 2695 r2695Den 2448 16 24 := by decide +kernel
private theorem r2695G154 : Budget r2695Packed 2695 r2695Den 2464 16 29 := by decide +kernel
private theorem r2695G155 : Budget r2695Packed 2695 r2695Den 2480 16 40 := by decide +kernel
private theorem r2695G156 : Budget r2695Packed 2695 r2695Den 2496 16 40 := by decide +kernel
private theorem r2695G157 : Budget r2695Packed 2695 r2695Den 2512 16 26 := by decide +kernel
private theorem r2695G158 : Budget r2695Packed 2695 r2695Den 2528 16 32 := by decide +kernel
private theorem r2695G159 : Budget r2695Packed 2695 r2695Den 2544 16 39 := by decide +kernel
private theorem r2695G160 : Budget r2695Packed 2695 r2695Den 2560 16 103 := by decide +kernel
private theorem r2695G161 : Budget r2695Packed 2695 r2695Den 2576 16 148 := by decide +kernel
private theorem r2695G162 : Budget r2695Packed 2695 r2695Den 2592 16 99 := by decide +kernel
private theorem r2695G163 : Budget r2695Packed 2695 r2695Den 2608 16 181 := by decide +kernel
private theorem r2695G164 : Budget r2695Packed 2695 r2695Den 2624 16 227 := by decide +kernel
private theorem r2695G165 : Budget r2695Packed 2695 r2695Den 2640 16 344 := by decide +kernel
private theorem r2695G166 : Budget r2695Packed 2695 r2695Den 2656 16 270 := by decide +kernel
private theorem r2695G167 : Budget r2695Packed 2695 r2695Den 2672 16 285 := by decide +kernel
private theorem r2695G168 : Budget r2695Packed 2695 r2695Den 2688 16 6 := by decide +kernel
private theorem r2695G169 : Budget r2695Packed 2695 r2695Den 2704 4 0 := by decide +kernel
private theorem r2695S2304N32 : Budget r2695Packed 2695 r2695Den 2304 32 2 := @join r2695Packed 2695 r2695Den 2304 16 16 1 1 r2695G144 r2695G145
private theorem r2695S2336N32 : Budget r2695Packed 2695 r2695Den 2336 32 2 := @join r2695Packed 2695 r2695Den 2336 16 16 1 1 r2695G146 r2695G147
private theorem r2695S2368N32 : Budget r2695Packed 2695 r2695Den 2368 32 92 := @join r2695Packed 2695 r2695Den 2368 16 16 2 90 r2695G148 r2695G149
private theorem r2695S2400N32 : Budget r2695Packed 2695 r2695Den 2400 32 113 := @join r2695Packed 2695 r2695Den 2400 16 16 64 49 r2695G150 r2695G151
private theorem r2695S2432N32 : Budget r2695Packed 2695 r2695Den 2432 32 51 := @join r2695Packed 2695 r2695Den 2432 16 16 27 24 r2695G152 r2695G153
private theorem r2695S2464N32 : Budget r2695Packed 2695 r2695Den 2464 32 69 := @join r2695Packed 2695 r2695Den 2464 16 16 29 40 r2695G154 r2695G155
private theorem r2695S2496N32 : Budget r2695Packed 2695 r2695Den 2496 32 66 := @join r2695Packed 2695 r2695Den 2496 16 16 40 26 r2695G156 r2695G157
private theorem r2695S2528N32 : Budget r2695Packed 2695 r2695Den 2528 32 71 := @join r2695Packed 2695 r2695Den 2528 16 16 32 39 r2695G158 r2695G159
private theorem r2695S2560N32 : Budget r2695Packed 2695 r2695Den 2560 32 251 := @join r2695Packed 2695 r2695Den 2560 16 16 103 148 r2695G160 r2695G161
private theorem r2695S2592N32 : Budget r2695Packed 2695 r2695Den 2592 32 280 := @join r2695Packed 2695 r2695Den 2592 16 16 99 181 r2695G162 r2695G163
private theorem r2695S2624N32 : Budget r2695Packed 2695 r2695Den 2624 32 571 := @join r2695Packed 2695 r2695Den 2624 16 16 227 344 r2695G164 r2695G165
private theorem r2695S2656N32 : Budget r2695Packed 2695 r2695Den 2656 32 555 := @join r2695Packed 2695 r2695Den 2656 16 16 270 285 r2695G166 r2695G167
private theorem r2695S2688N20 : Budget r2695Packed 2695 r2695Den 2688 20 6 := @join r2695Packed 2695 r2695Den 2688 16 4 6 0 r2695G168 r2695G169
private theorem r2695S2304N64 : Budget r2695Packed 2695 r2695Den 2304 64 4 := @join r2695Packed 2695 r2695Den 2304 32 32 2 2 r2695S2304N32 r2695S2336N32
private theorem r2695S2368N64 : Budget r2695Packed 2695 r2695Den 2368 64 205 := @join r2695Packed 2695 r2695Den 2368 32 32 92 113 r2695S2368N32 r2695S2400N32
private theorem r2695S2432N64 : Budget r2695Packed 2695 r2695Den 2432 64 120 := @join r2695Packed 2695 r2695Den 2432 32 32 51 69 r2695S2432N32 r2695S2464N32
private theorem r2695S2496N64 : Budget r2695Packed 2695 r2695Den 2496 64 137 := @join r2695Packed 2695 r2695Den 2496 32 32 66 71 r2695S2496N32 r2695S2528N32
private theorem r2695S2560N64 : Budget r2695Packed 2695 r2695Den 2560 64 531 := @join r2695Packed 2695 r2695Den 2560 32 32 251 280 r2695S2560N32 r2695S2592N32
private theorem r2695S2624N64 : Budget r2695Packed 2695 r2695Den 2624 64 1126 := @join r2695Packed 2695 r2695Den 2624 32 32 571 555 r2695S2624N32 r2695S2656N32
private theorem r2695S2304N128 : Budget r2695Packed 2695 r2695Den 2304 128 209 := @join r2695Packed 2695 r2695Den 2304 64 64 4 205 r2695S2304N64 r2695S2368N64
private theorem r2695S2432N128 : Budget r2695Packed 2695 r2695Den 2432 128 257 := @join r2695Packed 2695 r2695Den 2432 64 64 120 137 r2695S2432N64 r2695S2496N64
private theorem r2695S2560N128 : Budget r2695Packed 2695 r2695Den 2560 128 1657 := @join r2695Packed 2695 r2695Den 2560 64 64 531 1126 r2695S2560N64 r2695S2624N64
private theorem r2695S2304N256 : Budget r2695Packed 2695 r2695Den 2304 256 466 := @join r2695Packed 2695 r2695Den 2304 128 128 209 257 r2695S2304N128 r2695S2432N128
private theorem r2695S2560N148 : Budget r2695Packed 2695 r2695Den 2560 148 1663 := @join r2695Packed 2695 r2695Den 2560 128 20 1657 6 r2695S2560N128 r2695S2688N20
private theorem r2695S2304N404 : Budget r2695Packed 2695 r2695Den 2304 404 2129 := @join r2695Packed 2695 r2695Den 2304 256 148 466 1663 r2695S2304N256 r2695S2560N148
theorem r2695Part3 : Budget r2695Packed 2695 r2695Den 2304 404 2129 := r2695S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
