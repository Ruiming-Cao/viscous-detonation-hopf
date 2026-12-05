import Round2uBatch2487Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2487G144 : Budget r2487Packed 2487 r2487Den 2304 16 1 := by decide +kernel
private theorem r2487G145 : Budget r2487Packed 2487 r2487Den 2320 16 1 := by decide +kernel
private theorem r2487G146 : Budget r2487Packed 2487 r2487Den 2336 16 1 := by decide +kernel
private theorem r2487G147 : Budget r2487Packed 2487 r2487Den 2352 16 1 := by decide +kernel
private theorem r2487G148 : Budget r2487Packed 2487 r2487Den 2368 16 2 := by decide +kernel
private theorem r2487G149 : Budget r2487Packed 2487 r2487Den 2384 16 89 := by decide +kernel
private theorem r2487G150 : Budget r2487Packed 2487 r2487Den 2400 16 43 := by decide +kernel
private theorem r2487G151 : Budget r2487Packed 2487 r2487Den 2416 16 53 := by decide +kernel
private theorem r2487G152 : Budget r2487Packed 2487 r2487Den 2432 16 39 := by decide +kernel
private theorem r2487G153 : Budget r2487Packed 2487 r2487Den 2448 16 40 := by decide +kernel
private theorem r2487G154 : Budget r2487Packed 2487 r2487Den 2464 16 82 := by decide +kernel
private theorem r2487G155 : Budget r2487Packed 2487 r2487Den 2480 16 69 := by decide +kernel
private theorem r2487G156 : Budget r2487Packed 2487 r2487Den 2496 16 17 := by decide +kernel
private theorem r2487G157 : Budget r2487Packed 2487 r2487Den 2512 16 50 := by decide +kernel
private theorem r2487G158 : Budget r2487Packed 2487 r2487Den 2528 16 24 := by decide +kernel
private theorem r2487G159 : Budget r2487Packed 2487 r2487Den 2544 16 44 := by decide +kernel
private theorem r2487G160 : Budget r2487Packed 2487 r2487Den 2560 16 78 := by decide +kernel
private theorem r2487G161 : Budget r2487Packed 2487 r2487Den 2576 16 62 := by decide +kernel
private theorem r2487G162 : Budget r2487Packed 2487 r2487Den 2592 16 88 := by decide +kernel
private theorem r2487G163 : Budget r2487Packed 2487 r2487Den 2608 16 95 := by decide +kernel
private theorem r2487G164 : Budget r2487Packed 2487 r2487Den 2624 16 180 := by decide +kernel
private theorem r2487G165 : Budget r2487Packed 2487 r2487Den 2640 16 163 := by decide +kernel
private theorem r2487G166 : Budget r2487Packed 2487 r2487Den 2656 16 275 := by decide +kernel
private theorem r2487G167 : Budget r2487Packed 2487 r2487Den 2672 16 162 := by decide +kernel
private theorem r2487G168 : Budget r2487Packed 2487 r2487Den 2688 16 8 := by decide +kernel
private theorem r2487G169 : Budget r2487Packed 2487 r2487Den 2704 4 0 := by decide +kernel
private theorem r2487S2304N32 : Budget r2487Packed 2487 r2487Den 2304 32 2 := @join r2487Packed 2487 r2487Den 2304 16 16 1 1 r2487G144 r2487G145
private theorem r2487S2336N32 : Budget r2487Packed 2487 r2487Den 2336 32 2 := @join r2487Packed 2487 r2487Den 2336 16 16 1 1 r2487G146 r2487G147
private theorem r2487S2368N32 : Budget r2487Packed 2487 r2487Den 2368 32 91 := @join r2487Packed 2487 r2487Den 2368 16 16 2 89 r2487G148 r2487G149
private theorem r2487S2400N32 : Budget r2487Packed 2487 r2487Den 2400 32 96 := @join r2487Packed 2487 r2487Den 2400 16 16 43 53 r2487G150 r2487G151
private theorem r2487S2432N32 : Budget r2487Packed 2487 r2487Den 2432 32 79 := @join r2487Packed 2487 r2487Den 2432 16 16 39 40 r2487G152 r2487G153
private theorem r2487S2464N32 : Budget r2487Packed 2487 r2487Den 2464 32 151 := @join r2487Packed 2487 r2487Den 2464 16 16 82 69 r2487G154 r2487G155
private theorem r2487S2496N32 : Budget r2487Packed 2487 r2487Den 2496 32 67 := @join r2487Packed 2487 r2487Den 2496 16 16 17 50 r2487G156 r2487G157
private theorem r2487S2528N32 : Budget r2487Packed 2487 r2487Den 2528 32 68 := @join r2487Packed 2487 r2487Den 2528 16 16 24 44 r2487G158 r2487G159
private theorem r2487S2560N32 : Budget r2487Packed 2487 r2487Den 2560 32 140 := @join r2487Packed 2487 r2487Den 2560 16 16 78 62 r2487G160 r2487G161
private theorem r2487S2592N32 : Budget r2487Packed 2487 r2487Den 2592 32 183 := @join r2487Packed 2487 r2487Den 2592 16 16 88 95 r2487G162 r2487G163
private theorem r2487S2624N32 : Budget r2487Packed 2487 r2487Den 2624 32 343 := @join r2487Packed 2487 r2487Den 2624 16 16 180 163 r2487G164 r2487G165
private theorem r2487S2656N32 : Budget r2487Packed 2487 r2487Den 2656 32 437 := @join r2487Packed 2487 r2487Den 2656 16 16 275 162 r2487G166 r2487G167
private theorem r2487S2688N20 : Budget r2487Packed 2487 r2487Den 2688 20 8 := @join r2487Packed 2487 r2487Den 2688 16 4 8 0 r2487G168 r2487G169
private theorem r2487S2304N64 : Budget r2487Packed 2487 r2487Den 2304 64 4 := @join r2487Packed 2487 r2487Den 2304 32 32 2 2 r2487S2304N32 r2487S2336N32
private theorem r2487S2368N64 : Budget r2487Packed 2487 r2487Den 2368 64 187 := @join r2487Packed 2487 r2487Den 2368 32 32 91 96 r2487S2368N32 r2487S2400N32
private theorem r2487S2432N64 : Budget r2487Packed 2487 r2487Den 2432 64 230 := @join r2487Packed 2487 r2487Den 2432 32 32 79 151 r2487S2432N32 r2487S2464N32
private theorem r2487S2496N64 : Budget r2487Packed 2487 r2487Den 2496 64 135 := @join r2487Packed 2487 r2487Den 2496 32 32 67 68 r2487S2496N32 r2487S2528N32
private theorem r2487S2560N64 : Budget r2487Packed 2487 r2487Den 2560 64 323 := @join r2487Packed 2487 r2487Den 2560 32 32 140 183 r2487S2560N32 r2487S2592N32
private theorem r2487S2624N64 : Budget r2487Packed 2487 r2487Den 2624 64 780 := @join r2487Packed 2487 r2487Den 2624 32 32 343 437 r2487S2624N32 r2487S2656N32
private theorem r2487S2304N128 : Budget r2487Packed 2487 r2487Den 2304 128 191 := @join r2487Packed 2487 r2487Den 2304 64 64 4 187 r2487S2304N64 r2487S2368N64
private theorem r2487S2432N128 : Budget r2487Packed 2487 r2487Den 2432 128 365 := @join r2487Packed 2487 r2487Den 2432 64 64 230 135 r2487S2432N64 r2487S2496N64
private theorem r2487S2560N128 : Budget r2487Packed 2487 r2487Den 2560 128 1103 := @join r2487Packed 2487 r2487Den 2560 64 64 323 780 r2487S2560N64 r2487S2624N64
private theorem r2487S2304N256 : Budget r2487Packed 2487 r2487Den 2304 256 556 := @join r2487Packed 2487 r2487Den 2304 128 128 191 365 r2487S2304N128 r2487S2432N128
private theorem r2487S2560N148 : Budget r2487Packed 2487 r2487Den 2560 148 1111 := @join r2487Packed 2487 r2487Den 2560 128 20 1103 8 r2487S2560N128 r2487S2688N20
private theorem r2487S2304N404 : Budget r2487Packed 2487 r2487Den 2304 404 1667 := @join r2487Packed 2487 r2487Den 2304 256 148 556 1111 r2487S2304N256 r2487S2560N148
theorem r2487Part3 : Budget r2487Packed 2487 r2487Den 2304 404 1667 := r2487S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
