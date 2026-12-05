import Round2uBatch2403Data
namespace HopfSpec.MixedReport.FrozenRows.RowBatch
open LeftArc.WeightedBatch FrozenMatching
set_option maxHeartbeats 0
set_option maxRecDepth 5000
private theorem r2403G144 : Budget r2403Packed 2403 r2403Den 2304 16 1 := by decide +kernel
private theorem r2403G145 : Budget r2403Packed 2403 r2403Den 2320 16 1 := by decide +kernel
private theorem r2403G146 : Budget r2403Packed 2403 r2403Den 2336 16 1 := by decide +kernel
private theorem r2403G147 : Budget r2403Packed 2403 r2403Den 2352 16 2 := by decide +kernel
private theorem r2403G148 : Budget r2403Packed 2403 r2403Den 2368 16 10 := by decide +kernel
private theorem r2403G149 : Budget r2403Packed 2403 r2403Den 2384 16 69 := by decide +kernel
private theorem r2403G150 : Budget r2403Packed 2403 r2403Den 2400 16 22 := by decide +kernel
private theorem r2403G151 : Budget r2403Packed 2403 r2403Den 2416 16 11 := by decide +kernel
private theorem r2403G152 : Budget r2403Packed 2403 r2403Den 2432 16 8 := by decide +kernel
private theorem r2403G153 : Budget r2403Packed 2403 r2403Den 2448 16 9 := by decide +kernel
private theorem r2403G154 : Budget r2403Packed 2403 r2403Den 2464 16 12 := by decide +kernel
private theorem r2403G155 : Budget r2403Packed 2403 r2403Den 2480 16 10 := by decide +kernel
private theorem r2403G156 : Budget r2403Packed 2403 r2403Den 2496 16 14 := by decide +kernel
private theorem r2403G157 : Budget r2403Packed 2403 r2403Den 2512 16 15 := by decide +kernel
private theorem r2403G158 : Budget r2403Packed 2403 r2403Den 2528 16 16 := by decide +kernel
private theorem r2403G159 : Budget r2403Packed 2403 r2403Den 2544 16 23 := by decide +kernel
private theorem r2403G160 : Budget r2403Packed 2403 r2403Den 2560 16 28 := by decide +kernel
private theorem r2403G161 : Budget r2403Packed 2403 r2403Den 2576 16 23 := by decide +kernel
private theorem r2403G162 : Budget r2403Packed 2403 r2403Den 2592 16 36 := by decide +kernel
private theorem r2403G163 : Budget r2403Packed 2403 r2403Den 2608 16 44 := by decide +kernel
private theorem r2403G164 : Budget r2403Packed 2403 r2403Den 2624 16 52 := by decide +kernel
private theorem r2403G165 : Budget r2403Packed 2403 r2403Den 2640 16 86 := by decide +kernel
private theorem r2403G166 : Budget r2403Packed 2403 r2403Den 2656 16 75 := by decide +kernel
private theorem r2403G167 : Budget r2403Packed 2403 r2403Den 2672 16 118 := by decide +kernel
private theorem r2403G168 : Budget r2403Packed 2403 r2403Den 2688 16 2 := by decide +kernel
private theorem r2403G169 : Budget r2403Packed 2403 r2403Den 2704 4 0 := by decide +kernel
private theorem r2403S2304N32 : Budget r2403Packed 2403 r2403Den 2304 32 2 := @join r2403Packed 2403 r2403Den 2304 16 16 1 1 r2403G144 r2403G145
private theorem r2403S2336N32 : Budget r2403Packed 2403 r2403Den 2336 32 3 := @join r2403Packed 2403 r2403Den 2336 16 16 1 2 r2403G146 r2403G147
private theorem r2403S2368N32 : Budget r2403Packed 2403 r2403Den 2368 32 79 := @join r2403Packed 2403 r2403Den 2368 16 16 10 69 r2403G148 r2403G149
private theorem r2403S2400N32 : Budget r2403Packed 2403 r2403Den 2400 32 33 := @join r2403Packed 2403 r2403Den 2400 16 16 22 11 r2403G150 r2403G151
private theorem r2403S2432N32 : Budget r2403Packed 2403 r2403Den 2432 32 17 := @join r2403Packed 2403 r2403Den 2432 16 16 8 9 r2403G152 r2403G153
private theorem r2403S2464N32 : Budget r2403Packed 2403 r2403Den 2464 32 22 := @join r2403Packed 2403 r2403Den 2464 16 16 12 10 r2403G154 r2403G155
private theorem r2403S2496N32 : Budget r2403Packed 2403 r2403Den 2496 32 29 := @join r2403Packed 2403 r2403Den 2496 16 16 14 15 r2403G156 r2403G157
private theorem r2403S2528N32 : Budget r2403Packed 2403 r2403Den 2528 32 39 := @join r2403Packed 2403 r2403Den 2528 16 16 16 23 r2403G158 r2403G159
private theorem r2403S2560N32 : Budget r2403Packed 2403 r2403Den 2560 32 51 := @join r2403Packed 2403 r2403Den 2560 16 16 28 23 r2403G160 r2403G161
private theorem r2403S2592N32 : Budget r2403Packed 2403 r2403Den 2592 32 80 := @join r2403Packed 2403 r2403Den 2592 16 16 36 44 r2403G162 r2403G163
private theorem r2403S2624N32 : Budget r2403Packed 2403 r2403Den 2624 32 138 := @join r2403Packed 2403 r2403Den 2624 16 16 52 86 r2403G164 r2403G165
private theorem r2403S2656N32 : Budget r2403Packed 2403 r2403Den 2656 32 193 := @join r2403Packed 2403 r2403Den 2656 16 16 75 118 r2403G166 r2403G167
private theorem r2403S2688N20 : Budget r2403Packed 2403 r2403Den 2688 20 2 := @join r2403Packed 2403 r2403Den 2688 16 4 2 0 r2403G168 r2403G169
private theorem r2403S2304N64 : Budget r2403Packed 2403 r2403Den 2304 64 5 := @join r2403Packed 2403 r2403Den 2304 32 32 2 3 r2403S2304N32 r2403S2336N32
private theorem r2403S2368N64 : Budget r2403Packed 2403 r2403Den 2368 64 112 := @join r2403Packed 2403 r2403Den 2368 32 32 79 33 r2403S2368N32 r2403S2400N32
private theorem r2403S2432N64 : Budget r2403Packed 2403 r2403Den 2432 64 39 := @join r2403Packed 2403 r2403Den 2432 32 32 17 22 r2403S2432N32 r2403S2464N32
private theorem r2403S2496N64 : Budget r2403Packed 2403 r2403Den 2496 64 68 := @join r2403Packed 2403 r2403Den 2496 32 32 29 39 r2403S2496N32 r2403S2528N32
private theorem r2403S2560N64 : Budget r2403Packed 2403 r2403Den 2560 64 131 := @join r2403Packed 2403 r2403Den 2560 32 32 51 80 r2403S2560N32 r2403S2592N32
private theorem r2403S2624N64 : Budget r2403Packed 2403 r2403Den 2624 64 331 := @join r2403Packed 2403 r2403Den 2624 32 32 138 193 r2403S2624N32 r2403S2656N32
private theorem r2403S2304N128 : Budget r2403Packed 2403 r2403Den 2304 128 117 := @join r2403Packed 2403 r2403Den 2304 64 64 5 112 r2403S2304N64 r2403S2368N64
private theorem r2403S2432N128 : Budget r2403Packed 2403 r2403Den 2432 128 107 := @join r2403Packed 2403 r2403Den 2432 64 64 39 68 r2403S2432N64 r2403S2496N64
private theorem r2403S2560N128 : Budget r2403Packed 2403 r2403Den 2560 128 462 := @join r2403Packed 2403 r2403Den 2560 64 64 131 331 r2403S2560N64 r2403S2624N64
private theorem r2403S2304N256 : Budget r2403Packed 2403 r2403Den 2304 256 224 := @join r2403Packed 2403 r2403Den 2304 128 128 117 107 r2403S2304N128 r2403S2432N128
private theorem r2403S2560N148 : Budget r2403Packed 2403 r2403Den 2560 148 464 := @join r2403Packed 2403 r2403Den 2560 128 20 462 2 r2403S2560N128 r2403S2688N20
private theorem r2403S2304N404 : Budget r2403Packed 2403 r2403Den 2304 404 688 := @join r2403Packed 2403 r2403Den 2304 256 148 224 464 r2403S2304N256 r2403S2560N148
theorem r2403Part3 : Budget r2403Packed 2403 r2403Den 2304 404 688 := r2403S2304N404
end HopfSpec.MixedReport.FrozenRows.RowBatch
